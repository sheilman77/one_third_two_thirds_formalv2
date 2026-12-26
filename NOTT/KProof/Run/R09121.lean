import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09121
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,63,87],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10048585593609,[],[[47402843136830000,7,5,6],[5248297719230000000,1,7],[26970332355630000000,1,8],[2048649477410000000000,5,6,8],[53983992900000000,1,0],[53983992900000000,1,1],[53983992900000000,1,2],[53983992900000000,1,3],[53983992900000000,1,4],[53983992900000000,1,5],[53983992900000000,1,6]]⟩
def wire : List Int := (([9,7,-31476993217938,27,0,0,0,3259651802515,0,0,1,1,0,3254253403225,0,1,0,5398399290,2,1,0,3254253403225,0,1,0,5398399290,3,2,1,3248855003935,0,2,2,10796798580,1,10796798580,5,2,1,6475702147511,0,1,1,-6442897488572,7,3,1,6470303748221] ++ ([0,2,5,16195197870,3,-9664346232858,11,3,1,3243456604645,0,1,3,16195197870,15,4,1,6464905348931,0,2,11,-12885794977144,7,21593597160,21,3,1,6470303748221,0,1,5,16195197870,23,4,1,6464905348931,0,2,21,21593597160,7,21593597160,31,5,1,6459506949641,0,2] ++ [23,26991996450,15,26991996450,47,5,1,541024969793,0,1,15,29619401895690,63,6,1,535626570503,0,2,47,32390395740,31,35543282274828,69,3,1,7113289107084,0,1,5,-1912760878719,71,4,1,7107890707794,0,2,69,21593597160,7,-2550347838292,79,5,1,7102492308504,0,2,71,26991996450])) ++ ([15,-3187934797865,85,4,1,7107890707794,0,2,69,21593597160,21,-2550347838292,87,5,1,7102492308504,0,3,85,26991996450,71,26991996450,23,-3187934797865,95,6,1,7097093909214,0,3,87,32390395740,79,32390395740,31,-3825521757438,111,6,1,1178611929366,0,2,79,35543282274828,47,-3825521757438,127,7] ++ ([1,1173213530076,0,3,111,37788795030,95,41467162653966,63,-4463108717011,191,7,1,10796798580,0,1,63,3673808403461,255,8,1,648383758153,0,2,191,-5100695676584,127,4198638175384,343,6,1,6454108550351,0,1,87,3890302548918,351,7,1,6448710151061,0,2,343,37788795030,95,4538686307071,383,8] ++ [1,524829771923,0,2,351,47391043033104,127,5187070065224,511,9,1,0,0,2,383,4723467947307,255,5835453823377])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,191,255,343,351,383,511],27,511,-31476993217938,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3259651802515,0,21206954260280,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,191,255,343,351,383,511]⟩] (HAppend.hAppend [⟨1,3254253403225,0,21201555860990,[(0, 5398399290)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,191,255,343,351,383,511]⟩] [⟨2,3254253403225,0,21201555860990,[(0, 5398399290)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,191,255,343,351,383,511]⟩])) (HAppend.hAppend [⟨3,3248855003935,0,21190759062410,[(2, 10796798580),(1, 10796798580)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,191,255,343,351,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,6475702147511,0,34098147636714,[(1, -6442897488572)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,191,255,343,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6470303748221,0,34081952438844,[(5, 16195197870),(3, -9664346232858)],[7,15,23,31,47,63,71,79,87,95,111,127,191,255,343,351,383,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,3243456604645,0,21174563864540,[(3, 16195197870)],[11,15,31,47,63,79,95,111,127,191,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,6464905348931,0,34060358841684,[(11, -12885794977144),(7, 21593597160)],[15,31,47,63,79,95,111,127,191,255,351,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,6470303748221,0,40000434418692,[(5, 16195197870)],[21,23,31,63,85,87,95,127,191,255,343,351,383,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,6464905348931,0,39978840821532,[(21, 21593597160),(7, 21593597160)],[23,31,63,87,95,127,191,255,343,351,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6459506949641,0,39951848825082,[(23, 26991996450),(15, 26991996450)],[31,63,95,127,191,255,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,541024969793,0,4440956945994,[(15, 29619401895690)],[47,63,111,127,191,255,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,535626570503,0,4408566550254,[(47, 32390395740),(31, 35543282274828)],[63,127,191,255,383,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨13,7113289107084,0,45540194675999,[(5, -1912760878719)],[69,71,79,85,87,95,111,127,255,343,351,383,511]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,7107890707794,0,45518601078839,[(69, 21593597160),(7, -2550347838292)],[71,79,87,95,111,127,255,343,351,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,7102492308504,0,45491609082389,[(71, 26991996450),(15, -3187934797865)],[79,95,111,127,255,351,383,511]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨16,7107890707794,0,51437083058687,[(69, 21593597160),(21, -2550347838292)],[85,87,95,127,255,343,351,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,7102492308504,0,51410091062237,[(85, 26991996450),(71, 26991996450),(23, -3187934797865)],[87,95,127,255,343,351,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,7097093909214,0,51377700666497,[(87, 32390395740),(79, 32390395740),(31, -3825521757438)],[95,127,255,351,383,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,1178611929366,0,9948326807561,[(79, 35543282274828),(47, -3825521757438)],[111,127,255,383,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,1173213530076,0,9910538012531,[(111, 37788795030),(95, 41467162653966),(63, -4463108717011)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,10796798580,0,734758146793,[(63, 3673808403461)],[191,255,511]⟩])) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨22,648383758153,0,5835453823377,[(191, -5100695676584),(127, 4198638175384)],[255,511]⟩] (List.replicate 87 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,6454108550351,0,52152299775441,[(87, 3890302548918)],[343,351,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,6448710151061,0,52114510980411,[(343, 37788795030),(95, 4538686307071)],[351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,524829771923,0,4723467947307,[(351, 47391043033104),(127, 5187070065224)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨26,0,0,0,[(383, 4723467947307),(255, 5835453823377)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,191,255,343,351,383]⟩
def initial : Sparse.Cells := [(26, 164, 847263845869828),(25, 94, 257554455788998),(24, 38, -1462913701803370),(23, 10, -379506863314770),(22, 70, -262778364602418),(21, 14, -55624961633618),(20, 56, -370867401318128),(19, 14, -152067254402482),(18, 28, -1210867943036888),(17, 10, -418409888803950),(16, 2, -80254304536421),(15, 9, -392181595144788),(14, 4, -167605288718857),(13, 1, -39827253185939),(12, 14, -107058279282072),(11, 5, -60647590943956),(10, 9, -366462180790268),(9, 4, -157960508335912),(8, 1, -37898297109350),(7, 5, -208744600422406),(6, 2, -62889205644396),(5, 3, -120148585615202),(4, 1, -37914492307220),(3, 2, -62921596040136),(2, 1, -31471594818648),(1, 1, -31471594818648),(0, 1, -31476993217938)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,16,[]⟩,⟨5,6,[]⟩,⟨7,5,[]⟩,⟨11,14,[]⟩,⟨15,13,[]⟩,⟨21,0,[]⟩,⟨23,4,[]⟩,⟨31,3,[]⟩,⟨47,15,[]⟩,⟨63,4,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩]
def batchB016 : List Choice := [⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨343,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB016)⟩
end NOTTKernel.R09121

namespace NOTTKernel.R09121
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09121

namespace NOTTKernel.R09121
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09121

namespace NOTTKernel.R09121
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09121

namespace NOTTKernel.R09121
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09121

namespace NOTTKernel.R09121
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB016 : batchB016.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09121

namespace NOTTKernel.R09121
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB016)
end NOTTKernel.R09121

namespace NOTTKernel.R09121
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,63,87],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09121
