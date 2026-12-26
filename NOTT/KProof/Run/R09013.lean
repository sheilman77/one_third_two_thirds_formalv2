import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09013
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,21,215],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090908,[],[[1303326789591000000000,5,1,3],[43483366052040000,7,5,6],[33364868889060000000,1,8],[1021950726399000000000,5,6,8],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6],[101010101010000000,1,7]]⟩
def wire : List Int := (([9,7,-33590891192669,32,0,0,0,4720621759304,0,0,1,1,0,4710520749203,0,1,0,10101010101,2,1,0,2103867170021,0,1,0,2616754589283,3,2,1,2093766159920,0,2,2,20202020202,1,5233509178566,5,2,1,6803149528725,0,1,1,-4185257559044,7,3,1,4186394939442] ++ ([0,2,5,7850263767849,3,-6277886338566,11,3,1,3386991939410,0,1,3,-3879677338470,15,4,1,5479620718932,0,2,11,-8370515118088,7,-5172903117960,21,3,1,6793048518624,0,1,5,30303030303,23,4,1,4176293929341,0,2,21,10467018357132,7,40404040404,31,5,1,5469519708831,0,2] ++ [23,-6466128897450,15,50505050505,47,5,1,40404040404,0,1,15,27196083392640,63,6,1,30303030303,0,2,47,60606060606,31,32635300071168,69,3,1,9097483671030,0,1,5,-6883002426915,71,4,1,6480729081747,0,2,69,10467018357132,7,-9177336569220,79,5,1,7773954861237,0,2,71,-6466128897450])) ++ (([15,-11471670711525,85,4,1,9087382660929,0,2,69,40404040404,21,-9177336569220,87,5,1,6470628071646,0,3,85,13083772946415,71,50505050505,23,-11471670711525,95,6,1,7763853851136,0,3,87,-7759354676940,79,60606060606,31,-13766004853830,111,6,1,2334738182709,0,2,79,32635300071168,47,-13766004853830,127,7] ++ [1,2324637172608,0,3,111,70707070707,95,38074516749696,63,-16060338996135,149,4,1,6782947508523,0,1,21,40404040404,151,5,1,4166192919240,0,2,149,13083772946415,23,50505050505,159,6,1,5459418698730,0,2,151,-7759354676940,31,60606060606,191,7,1,20202020202,0,2,159,38074516749696,63,70707070707]) ++ ([213,5,1,9077281650828,0,2,149,-11471670711525,85,50505050505,215,6,1,6460527061545,0,3,213,15700527535698,151,-13766004853830,87,60606060606,223,7,1,7753752841035,0,3,215,-9052580456430,159,-16060338996135,95,70707070707,255,8,1,2314536162507,0,3,223,43513733428224,191,-18354673138440,127,80808080808,471,7] ++ [1,4145990899038,0,1,215,16201753137549,479,8,1,5439216678528,0,2,471,-10345806235920,223,18516289300056,511,9,1,0,0,2,479,48952950106752,255,20830825462563])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,471,479,511],32,511,-33590891192669,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4720621759304,0,20190313001003,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,471,479,511]⟩] (HAppend.hAppend [⟨1,4710520749203,0,22786865570084,[(0, 10101010101)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,471,479,511]⟩] [⟨2,2103867170021,0,17573558411720,[(0, 2616754589283)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,471,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2093766159920,0,17553356391518,[(2, 20202020202),(1, 5233509178566)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,471,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,6803149528725,0,32480909497965,[(1, -4185257559044)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,471,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,4186394939442,0,24630645730116,[(5, 7850263767849),(3, -6277886338566)],[7,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,471,479,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,3386991939410,0,21433033729988,[(3, -3879677338470)],[11,15,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,5479620718932,0,29803548848076,[(11, -8370515118088),(7, -5172903117960)],[15,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,6793048518624,0,39183048925680,[(5, 30303030303)],[21,23,31,63,85,87,95,127,149,151,159,191,213,215,223,255,471,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,4176293929341,0,28716030568548,[(21, 10467018357132),(7, 40404040404)],[23,31,63,87,95,127,151,159,191,215,223,255,471,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,5469519708831,0,35182159465998,[(23, -6466128897450),(15, 50505050505)],[31,63,95,127,159,191,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,40404040404,0,2607465455436,[(15, 27196083392640)],[47,63,111,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,30303030303,0,2546859394830,[(47, 60606060606),(31, 32635300071168)],[63,127,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨13,9097483671030,0,57618530144928,[(5, -6883002426915)],[69,71,79,85,87,95,111,127,213,215,223,255,471,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,6480729081747,0,47151511787796,[(69, 10467018357132),(7, -9177336569220)],[71,79,87,95,111,127,215,223,255,471,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,7773954861237,0,53617640685246,[(71, -6466128897450),(15, -11471670711525)],[79,95,111,127,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,9087382660929,0,64310568562542,[(69, 40404040404),(21, -9177336569220)],[85,87,95,127,213,215,223,255,471,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,6470628071646,0,51226795616127,[(85, 13083772946415),(71, 50505050505),(23, -11471670711525)],[87,95,127,215,223,255,471,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,7763853851136,0,58986150293067,[(87, -7759354676940),(79, 60606060606),(31, -13766004853830)],[95,127,223,255,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,2334738182709,0,20982340614078,[(79, 32635300071168),(47, -13766004853830)],[111,127,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,2324637172608,0,20911633543371,[(111, 70707070707),(95, 38074516749696),(63, -16060338996135)],[127,255,511]⟩] (List.replicate 21 (default : Site))) (HAppend.hAppend [⟨21,6782947508523,0,45875087343294,[(21, 40404040404)],[149,151,159,191,213,215,223,255,471,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,4166192919240,0,32791314396879,[(149, 13083772946415),(23, 50505050505)],[151,159,191,215,223,255,471,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨23,5459418698730,0,40550669073819,[(151, -7759354676940),(31, 60606060606)],[159,191,223,255,479,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,20202020202,0,2476152324123,[(159, 38074516749696),(63, 70707070707)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 21 (default : Site)) [⟨25,9077281650828,0,70509424544079,[(149, -11471670711525),(85, 50505050505)],[213,215,223,255,471,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨26,6460527061545,0,54808897008381,[(213, 15700527535698),(151, -13766004853830),(87, 60606060606)],[215,223,255,471,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,7753752841035,0,64344558890787,[(215, -9052580456430),(159, -16060338996135),(95, 70707070707)],[223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,2314536162507,0,20830825462563,[(223, 43513733428224),(191, -18354673138440),(127, 80808080808)],[255,511]⟩]) (HAppend.hAppend (List.replicate 215 (default : Site)) [⟨29,4145990899038,0,38607143870832,[(215, 16201753137549)],[471,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨30,5439216678528,0,48952950106752,[(471, -10345806235920),(223, 18516289300056)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,0,0,0,[(479, 48952950106752),(255, 20830825462563)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,471,479]⟩
def initial : Sparse.Cells := [(31, 222, 2178425598576747),(30, 78, -2561421486131742),(29, 18, -426854331651786),(28, 144, -2078121890227239),(27, 60, -3059320000236756),(26, 18, -718485888127668),(25, 3, -140587728690072),(24, 28, -139890671333809),(23, 14, -547206511733346),(22, 5, -153329833993516),(21, 1, -37695340670905),(20, 56, -980329628999042),(19, 14, -288027753754525),(18, 28, -1407816204193908),(17, 10, -403445944388084),(16, 2, -91521727408652),(15, 9, -447802764996824),(14, 4, -163486813757136),(13, 1, -44649050168527),(12, 14, -126717293086105),(11, 5, -65112665129063),(10, 9, -355625358900584),(9, 4, -128920286471046),(8, 1, -37735744711309),(7, 5, -201093082092263),(6, 2, -67060570264126),(5, 3, -101772772238081),(4, 1, -37766047741612),(3, 2, -59301215587186),(2, 1, -30974136603386),(1, 1, -33580790182568),(0, 1, -33590891192669)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,64,[]⟩,⟨5,18,[]⟩]
def batchB002 : List Choice := [⟨7,16,[]⟩,⟨11,36,[]⟩,⟨15,16,[]⟩,⟨21,6,[]⟩,⟨23,5,[]⟩,⟨31,4,[]⟩]
def batchB008 : List Choice := [⟨47,13,[]⟩,⟨63,4,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨149,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,1,[]⟩,⟨213,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨471,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB008))⟩
end NOTTKernel.R09013

namespace NOTTKernel.R09013
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09013

namespace NOTTKernel.R09013
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09013

namespace NOTTKernel.R09013
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09013

namespace NOTTKernel.R09013
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09013

namespace NOTTKernel.R09013
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09013

namespace NOTTKernel.R09013
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09013

namespace NOTTKernel.R09013
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB008))
end NOTTKernel.R09013

namespace NOTTKernel.R09013
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,21,215],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09013
