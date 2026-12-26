import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02457
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,5,23,127],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002721824832,[],[[194560892369100000,0,1,2],[419842684750900000,0,2,3],[371245369726900000,0,3,4],[1438507596350000000,1,7],[3402281040000000,1,0],[3402281040000000,1,1],[3402281040000000,1,2],[3402281040000000,1,3],[3402281040000000,1,4],[3402281040000000,1,5],[3402281040000000,1,6]]⟩
def wire : List Int := (([8,2,-4648319014277,25,0,0,0,146232356363,0,0,1,1,0,145892128259,0,1,0,340228104,2,1,1,145892128259,0,1,0,340228104,3,2,1,145551900155,0,2,2,680456208,1,680456208,5,2,1,145551900155,0,1,1,1946289379899,7,3,1,145211672051] ++ ([0,2,5,1020684312,3,1020684312,9,2,1,145551900155,0,1,1,4199107303717,11,3,1,145211672051,0,2,9,1020684312,3,4199447531821,13,3,1,145211672051,0,2,9,1946629608003,5,1020684312,15,4,1,144871443947,0,3,13,1360912416,11,1360912416,7,1360912416,19,3] ++ [1,145211672051,0,1,3,3713474381581,23,4,1,144871443947,0,2,19,1360912416,7,3713814609685,27,4,1,144871443947,0,2,19,4199787759925,11,1360912416,31,5,1,144531215843,0,3,27,1701140520,23,1701140520,15,1701140520,37,3,1,145211672051,0,1,5,1020684312,39,4])) ++ ([1,144871443947,0,2,37,1360912416,7,1360912416,45,4,1,144871443947,0,2,37,1360912416,13,1360912416,47,5,1,144531215843,0,3,45,1701140520,39,1701140520,15,1701140520,55,5,1,144531215843,0,2,39,3714154837789,23,1701140520,63,6,1,144190987739,0,3,55,2041368624] ++ ([47,2041368624,31,2041368624,87,5,1,144531215843,0,1,23,1701140520,95,6,1,144190987739,0,2,87,2041368624,31,2041368624,119,6,1,144190987739,0,2,87,2041368624,55,2041368624,127,7,1,143850759635,0,3,119,2381596728,95,2381596728,63,2381596728,255,8,1,0] ++ [0,1,127,1150806077080])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,87,95,119,127,255],25,255,-4648319014277,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,146232356363,0,1160332463992,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,87,95,119,127,255]⟩] [⟨1,145892128259,0,1159992235888,[(0, 340228104)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,87,95,119,127,255]⟩]) (HAppend.hAppend [⟨2,145892128259,0,1159992235888,[(0, 340228104)],[2,3,7,11,15,19,23,27,31,39,47,55,63,87,95,119,127,255]⟩] (HAppend.hAppend [⟨3,145551900155,0,1159311779680,[(2, 680456208),(1, 680456208)],[3,7,11,15,19,23,27,31,39,47,55,63,87,95,119,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,145551900155,0,1159311779680,[(1, 1946289379899)],[5,7,13,15,23,31,37,39,45,47,55,63,87,95,119,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,145211672051,0,1158291095368,[(5, 1020684312),(3, 1020684312)],[7,15,23,31,39,47,55,63,87,95,119,127,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,145551900155,0,1159311779680,[(1, 4199107303717)],[9,11,13,15,27,31,45,47,63,95,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,145211672051,0,1158291095368,[(9, 1020684312),(3, 4199447531821)],[11,15,27,31,47,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,145211672051,0,1158291095368,[(9, 1946629608003),(5, 1020684312)],[13,15,31,45,47,63,95,127,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,144871443947,0,1156930182952,[(13, 1360912416),(11, 1360912416),(7, 1360912416)],[15,31,47,63,95,127,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,145211672051,0,1158291095368,[(3, 3713474381581)],[19,23,27,31,55,63,87,95,119,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,144871443947,0,1156930182952,[(19, 1360912416),(7, 3713814609685)],[23,31,55,63,87,95,119,127,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,144871443947,0,1156930182952,[(19, 4199787759925),(11, 1360912416)],[27,31,63,95,127,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,144531215843,0,1155229042432,[(27, 1701140520),(23, 1701140520),(15, 1701140520)],[31,63,95,127,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,145211672051,0,1158291095368,[(5, 1020684312)],[37,39,45,47,55,63,119,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,144871443947,0,1156930182952,[(37, 1360912416),(7, 1360912416)],[39,47,55,63,119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨16,144871443947,0,1156930182952,[(37, 1360912416),(13, 1360912416)],[45,47,63,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨17,144531215843,0,1155229042432,[(45, 1701140520),(39, 1701140520),(15, 1701140520)],[47,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,144531215843,0,1155229042432,[(39, 3714154837789),(23, 1701140520)],[55,63,119,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,144190987739,0,1153187673808,[(55, 2041368624),(47, 2041368624),(31, 2041368624)],[63,127,255]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨20,144531215843,0,1155229042432,[(23, 1701140520)],[87,95,119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,144190987739,0,1153187673808,[(87, 2041368624),(31, 2041368624)],[95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨22,144190987739,0,1153187673808,[(87, 2041368624),(55, 2041368624)],[119,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨23,143850759635,0,1150806077080,[(119, 2381596728),(95, 2381596728),(63, 2381596728)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨24,0,0,0,[(127, 1150806077080)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,87,95,119,127]⟩
def initial : Sparse.Cells := [(24, 79, 23630549474074),(23, 79, -67283130615246),(22, 14, -5219651680772),(21, 23, -14683676540875),(20, 5, -2708200553549),(19, 42, -47567948535111),(18, 9, -2540030287959),(17, 15, -33091228263682),(16, 3, -3899496581129),(15, 4, -14688449085566),(14, 1, -2700668721962),(13, 18, -12022427465678),(12, 5, 5192457965898),(11, 5, -2716706256149),(10, 2, -1867647896768),(9, 8, -14528799704787),(8, 2, -1202910596415),(7, 3, -1343552394432),(6, 1, -448871482456),(5, 3, -11993224013268),(4, 1, -2701689406274),(3, 2, -9294596659930),(2, 1, -4647978786173),(1, 1, -4647978786173),(0, 1, -4648319014277)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,144,[]⟩]
def batchB001 : List Choice := [⟨3,66,[]⟩]
def batchB002 : List Choice := [⟨5,95,[]⟩]
def batchB003 : List Choice := [⟨7,38,[]⟩,⟨9,6,[]⟩,⟨11,3,[]⟩,⟨13,4,[]⟩,⟨15,6,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨37,22,[]⟩]
def batchB013 : List Choice := [⟨39,8,[]⟩,⟨45,8,[]⟩,⟨47,4,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB013)))⟩
end NOTTKernel.R02457

namespace NOTTKernel.R02457
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02457

namespace NOTTKernel.R02457
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02457

namespace NOTTKernel.R02457
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02457

namespace NOTTKernel.R02457
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 18, 229548996909974951177326875095178445686901695206578000840363104659169324052183002138431471781308116541471234958038576055581444209829650941871605669359358083031942330482518527818609985095715991831836528617043038048477242748291031762923506306337988960733614945685212704017685190140039830049118021473803455681288485845852457970666866304909215540959680879614558070320711982258634969706274788463313394227922810145558008258000246327037633603198144051268501299585831924377309824960508398289459681847138149287798589806004112184467759572468368116969835537473080739411517405183961671271957379614572935615963160)] 7 3469393272918444611586)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(4503599627370496, 13, 212049142065406225616582993769228185685861438636271589755752401420157699789473276607085818440504571758712620677304862752879282056156895491297605907732635967947916743279811279190741696492994253174364976445839280432515391405963052532328838988215597737193212527401611451387845532803378477148765980684593191803600667597260104091454588324706938916342530977249648869199429754248167376722549743976361939158707196457559760835961829329745234893680160792600)] 1 47),(Sparse.frame 126 [(2251799813685248, 17, 73664970875030440570212736010457147990825970416081350787850711755923473263439510388417665668608077806839024191215170630751325646993126511347718011591778297652885351443464075823707500748628329209646206743468216813179107995800546601878047962868868337827042888972496864529345455726414344119883420610963870106322975885216018434993860069755526339290354909158965609592221129696625486022726117676744268417596243443777911981454985319495841954321611098192324375250854412458985595943378878114821502636273933713782473208399615969590799768087948620603495713391073295717250297865512792088)] 4 403890534411),(Sparse.frame 127 [(1125899906842624, 18, 229548996909974951177326875095178445686901695206578000840363104659169324052183002138431471781308116541471234958038576055581444209829650941871605669359358083031942330482518527818609985095715991831836528617043038048477242748291031762923506306337988960733614945685212704017685190140039830049118021473803455681288485845852457970666866304909215540959680879614558070320711982258634969706274788463313394227922810145558008258000246327037633603198144051268501299585831924377309824960508398289459681847138149287798589806004112184467759572468368116969835537473080739411517405183961671271957379614572935615963160)] 5 827167814473735)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 144 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 48 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R02457

namespace NOTTKernel.R02457
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R02457

namespace NOTTKernel.R02457
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02457

namespace NOTTKernel.R02457
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02457

namespace NOTTKernel.R02457
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02457

namespace NOTTKernel.R02457
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02457

namespace NOTTKernel.R02457
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB013)))
end NOTTKernel.R02457

namespace NOTTKernel.R02457
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,5,23,127],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02457
