import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,13,223],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10046070352406,[],[[17561368291900000,3,5,6,5],[49121931585410000,7,6,7],[25672500957390000000,1,8],[2350061990847000000000,5,7,8],[51189280450000000,1,0],[51189280450000000,1,1],[51189280450000000,1,2],[51189280450000000,1,3],[51189280450000000,1,4],[51189280450000000,1,5],[51189280450000000,1,6],[51189280450000000,1,7]]⟩
def wire : List Int := (([9,2,-25122638195507,29,0,0,0,2608201520097,0,0,1,1,0,2603082592052,0,1,0,5118928045,2,1,1,2603082592052,0,1,0,5118928045,3,2,1,2614295736519,0,2,2,-22426288934,1,-22426288934,5,2,1,2597963664007,0,1,1,10237856090,7,3,1,2609176808474] ++ ([0,2,5,-33639433401,3,15356784135,9,2,1,2597963664007,0,1,1,10237856090,11,3,1,2609176808474,0,2,9,-33639433401,3,15356784135,13,3,1,6163832336365,0,2,9,-10697606017074,5,-10697606017074,15,4,1,6175045480832,0,3,13,-44852577868,11,-14263474689432,7,-14263474689432,23,4] ++ [1,2604057880429,0,1,7,20475712180,31,5,1,6169926552787,0,2,23,-17829343361790,15,25594640225,35,3,1,2417231053044,0,1,3,591194050425,39,4,1,2412112124999,0,2,35,20475712180,7,788258733900,43,4,1,2412112124999,0,2,35,20475712180,11,788258733900,47,5,1,5977980797357])) ++ ([0,3,43,-17829343361790,39,-17829343361790,15,985323417375,55,5,1,2406993196954,0,2,39,25594640225,23,985323417375,63,6,1,5972861869312,0,3,55,-21395212034148,47,30713568270,31,1182388100850,95,6,1,207302539565,0,1,31,35775744079332,127,7,1,10237856090,0,2,95,1379452784325,63,41738368092554] ++ ([141,4,1,6370782585167,0,1,13,-827800995208,143,5,1,6381995729634,0,2,141,-56065722335,15,-1034751244010,159,6,1,6376876801589,0,2,143,30713568270,31,-1241701492812,175,6,1,6184931046159,0,2,143,1182388100850,47,-1241701492812,191,7,1,6179812118114,0,3,175,35832496315,159,1379452784325] ++ [63,-1448651741614,223,7,1,414252788367,0,2,159,41738368092554,95,-1448651741614,255,8,1,217188104892,0,3,223,1576517467800,191,47700992105776,127,-1655601990416,479,8,1,197064683475,0,1,223,1737504839136,511,9,1,0,0,2,479,1773582151275,255,1954692944028])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,141,143,159,175,191,223,255,479,511],29,511,-25122638195507,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2608201520097,0,19627137518393,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,141,143,159,175,191,223,255,479,511]⟩] (HAppend.hAppend [⟨1,2603082592052,0,19622018590348,[(0, 5118928045)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,141,143,159,175,191,223,255,479,511]⟩] [⟨2,2603082592052,0,19638350662860,[(0, 5118928045)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,479,511]⟩])) (HAppend.hAppend [⟨3,2614295736519,0,19660776951794,[(2, -22426288934),(1, -22426288934)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2597963664007,0,19611780734258,[(1, 10237856090)],[5,7,13,15,23,31,39,47,55,63,95,127,141,143,159,175,191,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2609176808474,0,19645420167659,[(5, -33639433401),(3, 15356784135)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,2597963664007,0,23182768334661,[(1, 10237856090)],[9,11,13,15,31,43,47,63,95,127,141,143,159,175,191,223,255,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2609176808474,0,23216407768062,[(9, -33639433401),(3, 15356784135)],[11,15,31,43,47,63,95,127,143,159,175,191,223,255,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,6163832336365,0,37435029879626,[(9, -10697606017074),(5, -10697606017074)],[13,15,31,47,63,95,127,141,143,159,175,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6175045480832,0,37479882457494,[(13, -44852577868),(11, -14263474689432),(7, -14263474689432)],[15,31,47,63,95,127,143,159,175,191,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2604057880429,0,19624944455479,[(7, 20475712180)],[23,31,55,63,95,127,159,191,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,6169926552787,0,37454287817269,[(23, -17829343361790),(15, 25594640225)],[31,63,95,127,159,191,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,2417231053044,0,20688317364423,[(3, 591194050425)],[35,39,43,47,55,63,127,175,191,255,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,2412112124999,0,20667841652243,[(35, 20475712180),(7, 788258733900)],[39,47,55,63,127,175,191,255,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,2412112124999,0,24238829252646,[(35, 20475712180),(11, 788258733900)],[43,47,63,127,175,191,255,511]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,5977980797357,0,42068172614436,[(43, -17829343361790),(39, -17829343361790),(15, 985323417375)],[47,63,127,175,191,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,2406993196954,0,20642247012018,[(39, 25594640225),(23, 985323417375)],[55,63,127,191,255,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,5972861869312,0,42037459046166,[(55, -21395212034148),(47, 30713568270),(31, 1182388100850)],[63,127,191,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,207302539565,0,1678543737937,[(31, 35775744079332)],[95,127,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,10237856090,0,299090953612,[(95, 1379452784325),(63, 41738368092554)],[127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨20,6370782585167,0,45224102928900,[(13, -827800995208)],[141,143,159,175,191,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,6381995729634,0,45280168651235,[(141, -56065722335),(15, -1034751244010)],[143,159,175,191,223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,6376876801589,0,45249455082965,[(143, 30713568270),(31, -1241701492812)],[159,191,223,255,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,6184931046159,0,49691517546119,[(143, 1182388100850),(47, -1241701492812)],[175,191,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨24,6179812118114,0,49655685049804,[(175, 35832496315),(159, 1379452784325),(63, -1448651741614)],[191,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,414252788367,0,3511086990411,[(159, 41738368092554),(95, -1448651741614)],[223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,217188104892,0,1954692944028,[(223, 1576517467800),(191, 47700992105776),(127, -1655601990416)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 223 (default : Site)) [⟨27,197064683475,0,1773582151275,[(223, 1737504839136)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,0,0,0,[(479, 1773582151275),(255, 1954692944028)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,141,143,159,175,191,223,255,479]⟩
def initial : Sparse.Cells := [(28, 198, 973115637890016),(27, 32, 33291338312514),(26, 166, 558590642028054),(25, 32, -22308816539838),(24, 86, -3497483069328211),(23, 28, -1122877907791048),(22, 21, -839740093054235),(21, 10, -389716043171868),(20, 2, -73265376847308),(19, 48, 5117543369735),(18, 11, -43139284271483),(17, 37, -1511236772410855),(16, 8, -194326601574682),(15, 18, -722635118757064),(14, 5, -122081873775177),(13, 5, -122081873775177),(12, 2, -49097503011942),(11, 11, -436672469144135),(10, 3, -75328671252755),(9, 8, -308060524927810),(8, 2, -71609774856892),(7, 3, -75390098389295),(6, 1, -25107281411372),(5, 3, -75390098389295),(4, 1, -25107281411372),(3, 2, -50279891112792),(2, 1, -25117519267462),(1, 1, -25117519267462),(0, 1, -25122638195507)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,5,[]⟩,⟨7,4,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,2,[]⟩,⟨31,0,[]⟩,⟨35,3,[]⟩,⟨39,2,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨95,4,[]⟩,⟨127,0,[]⟩,⟨141,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R04961

namespace NOTTKernel.R04961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04961

namespace NOTTKernel.R04961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04961

namespace NOTTKernel.R04961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04961

namespace NOTTKernel.R04961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04961

namespace NOTTKernel.R04961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R04961

namespace NOTTKernel.R04961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,13,223],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04961
