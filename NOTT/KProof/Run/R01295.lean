import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01295
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,31,2],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10020656021632,[],[[699318410880900000,0,6,7],[42245516416800000,2,5,6],[8299967191190000,7,6,7],[66595442186800000000,25,7,20,173],[25820027040000000,1,0],[25820027040000000,1,1],[25820027040000000,1,2],[25820027040000000,1,3],[25820027040000000,1,4],[25820027040000000,1,5],[25820027040000000,1,6],[25820027040000000,1,7]]⟩
def wire : List Int := (([8,4,-12964709958915,27,0,0,0,1352564865367,0,0,1,1,1,1349982862663,0,1,0,2582002704,2,1,1,1556278547201,0,1,0,-203713681834,3,2,1,1553696544497,0,2,2,5164005408,1,-407427363668,5,2,1,1347400859959,0,1,1,5164005408,7,3,1,1551114541793] ++ ([0,2,5,-611141045502,3,7746008112,9,2,1,1347400859959,0,1,1,5164005408,11,3,1,1551114541793,0,2,9,-611141045502,3,7746008112,13,3,1,1344818857255,0,2,9,7746008112,5,7746008112,15,4,1,1548532539089,0,3,13,-814854727336,11,10328010816,7,10328010816,23,4] ++ [1,1548532539089,0,1,7,10328010816,31,5,1,1545950536385,0,2,23,12910013520,15,12910013520,55,5,1,701040208049,0,1,23,4237461655200,63,6,1,698458205345,0,2,55,15492016224,31,5084953986240,95,6,1,1351986458361,0,1,31,1163784468144,127,7,1,504494127321,0,2])) ++ ([95,5932446317280,63,1357748546168,130,2,1,1051784419880,0,1,2,8002172363451,131,3,1,1049202417176,0,2,130,7746008112,3,8506666490772,135,4,1,1046620414472,0,2,131,10328010816,7,9011160618093,139,4,1,1046620414472,0,2,131,10328010816,11,9011160618093,143,5,1,1044038411768,0,3] ++ ([139,12910013520,135,12910013520,15,9515654745414,151,5,1,1044038411768,0,2,135,12910013520,23,9515654745414,159,6,1,1041456409064,0,3,151,15492016224,143,15492016224,31,10020148872735,183,6,1,196546080728,0,2,151,5084953986240,55,10020148872735,191,7,1,193964078024,0,3,183,18074018928,159,5932446317280] ++ [63,10524643000056,223,7,1,847492331040,0,2,159,1357748546168,95,3531458891247,255,8,1,0,0,3,223,6779938648320,191,1551712624192,127,4035953018568])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,130,131,135,139,143,151,159,183,191,223,255],27,255,-12964709958915,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1352564865367,0,9053588209586,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,130,131,135,139,143,151,159,183,191,223,255]⟩] (HAppend.hAppend [⟨1,1349982862663,0,9051006206882,[(0, 2582002704)],[1,3,5,7,9,11,13,15,23,31,55,63,95,127,131,135,139,143,151,159,183,191,223,255]⟩] [⟨2,1556278547201,0,9669893260496,[(0, -203713681834)],[2,3,7,11,15,23,31,55,63,95,127,130,131,135,139,143,151,159,183,191,223,255]⟩])) (HAppend.hAppend [⟨3,1553696544497,0,9664729255088,[(2, 5164005408),(1, -407427363668)],[3,7,11,15,23,31,55,63,95,127,131,135,139,143,151,159,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1347400859959,0,9045842201474,[(1, 5164005408)],[5,7,13,15,23,31,55,63,95,127,135,143,151,159,183,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1551114541793,0,9656983246976,[(5, -611141045502),(3, 7746008112)],[7,15,23,31,55,63,95,127,135,143,151,159,183,191,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,1347400859959,0,9684456845272,[(1, 5164005408)],[9,11,13,15,31,63,95,127,139,143,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1551114541793,0,10501893575312,[(9, -611141045502),(3, 7746008112)],[11,15,31,63,95,127,139,143,159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1344818857255,0,9676710837160,[(9, 7746008112),(5, 7746008112)],[13,15,31,63,95,127,143,159,191,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,1548532539089,0,10491565564496,[(13, -814854727336),(11, 10328010816),(7, 10328010816)],[15,31,63,95,127,143,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1548532539089,0,9646655236160,[(7, 10328010816)],[23,31,55,63,95,127,151,159,183,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,1545950536385,0,10478655550976,[(23, 12910013520),(15, 12910013520)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨12,701040208049,0,5409193580960,[(23, 4237461655200)],[55,63,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,698458205345,0,5393701564736,[(55, 15492016224),(31, 5084953986240)],[63,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,1351986458361,0,9968399335848,[(31, 1163784468144)],[95,127,223,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨15,504494127321,0,4035953018568,[(95, 5932446317280),(63, 1357748546168)],[127,255]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨16,1051784419880,0,6685724661808,[(2, 8002172363451)],[130,131,135,139,143,151,159,183,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨17,1049202417176,0,6677978653696,[(130, 7746008112),(3, 8506666490772)],[131,135,139,143,151,159,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,1046620414472,0,6667650642880,[(131, 10328010816),(7, 9011160618093)],[135,143,151,159,183,191,223,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,1046620414472,0,7512560971216,[(131, 10328010816),(11, 9011160618093)],[139,143,159,191,223,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,1044038411768,0,7499650957696,[(139, 12910013520),(135, 12910013520),(15, 9515654745414)],[143,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,1044038411768,0,6654740629360,[(135, 12910013520),(23, 9515654745414)],[151,159,183,191,223,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,1041456409064,0,7484158941472,[(151, 15492016224),(143, 15492016224),(31, 10020148872735)],[159,191,223,255]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,196546080728,0,1569786643120,[(151, 5084953986240),(55, 10020148872735)],[183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,193964078024,0,1551712624192,[(183, 18074018928),(159, 5932446317280),(63, 10524643000056)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,847492331040,0,6779938648320,[(159, 1357748546168),(95, 3531458891247)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,0,0,0,[(223, 6779938648320),(191, 1551712624192),(127, 4035953018568)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,130,131,135,139,143,151,159,183,191,223]⟩
def initial : Sparse.Cells := [(26, 142, 287882462112442),(25, 51, -204354151409191),(24, 66, 112540888350152),(23, 12, 9354004680185),(22, 40, -162762303309319),(21, 9, -39128968876927),(20, 20, -86754773603080),(19, 6, -27698949291436),(18, 6, -27698949291436),(17, 3, -14677987242862),(16, 1, -5166251277298),(15, 25, -169393004553711),(14, 11, -134747837750309),(13, 14, -118910555939834),(12, 3, -27342058937253),(11, 11, -147549466899893),(10, 3, -40054443902853),(9, 8, -107637033145760),(8, 2, -25898435885382),(7, 3, -40085427935301),(6, 1, -12956963950803),(5, 3, -40085427935301),(4, 1, -12956963950803),(3, 2, -26532814955220),(2, 1, -13168423640749),(1, 1, -12962127956211),(0, 1, -12964709958915)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,38,[36,37]⟩,⟨2,25,[23,24]⟩,⟨3,19,[17,18]⟩]
def batchB003 : List Choice := [⟨5,25,[22,23,24]⟩,⟨7,16,[13,14,15]⟩,⟨9,11,[8,9,10]⟩,⟨11,9,[6,7,8]⟩,⟨13,9,[6,7,8]⟩,⟨15,8,[5,6,7]⟩]
def batchB009 : List Choice := [⟨23,14,[11,12,13]⟩,⟨31,7,[4,5,6]⟩,⟨55,18,[1,4,5,6,8,10,11,12,14,15,16,17]⟩,⟨63,8,[4,5,6,7]⟩,⟨95,5,[2,3,4]⟩,⟨127,5,[1,2,3,4]⟩,⟨130,0,[]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB009))⟩
end NOTTKernel.R01295

namespace NOTTKernel.R01295
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01295

namespace NOTTKernel.R01295
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01295

namespace NOTTKernel.R01295
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01295

namespace NOTTKernel.R01295
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01295

namespace NOTTKernel.R01295
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01295

namespace NOTTKernel.R01295
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01295

namespace NOTTKernel.R01295
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB009))
end NOTTKernel.R01295

namespace NOTTKernel.R01295
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,31,2],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01295
