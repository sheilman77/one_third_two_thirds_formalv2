import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07430
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,3,3],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005849749039,[],[[707168879334100000,0,3,4],[10017683328360000,7,4,5],[9009356342250000,7,5,6],[51280361979950000000,25,6,20,157],[8356784340000000,1,0],[8356784340000000,1,1],[8356784340000000,1,2],[8356784340000000,1,3],[8356784340000000,1,4],[8356784340000000,1,5],[8356784340000000,1,6]]⟩
def wire : List Int := (([7,1,-9808308219414,29,0,0,0,1031456988635,0,0,1,1,1,1030621310201,0,1,0,835678434,2,1,1,1030621310201,0,1,0,835678434,3,2,1,1502702702781,0,2,2,-944162785160,1,-944162785160,5,2,1,1029785631767,0,1,1,1671356868,7,3,1,1501867024347] ++ ([0,2,5,-1416244177740,3,2507035302,13,3,1,1028949953333,0,1,5,2507035302,15,4,1,1501031345913,0,2,13,-1888325570320,7,3342713736,19,3,1,251109172385,0,1,3,10826469384529,23,4,1,250273493951,0,2,19,3342713736,7,12078062914925,31,5,1,249437815517,0,2] ++ [23,4178392170,15,6257967651980,35,3,1,1378772171072,0,1,3,371791595127,39,4,1,1377936492638,0,2,35,3342713736,7,495722126836,47,5,1,1377100814204,0,2,39,4178392170,15,619652658545,51,4,1,127178640676,0,2,35,12078062914925,19,495722126836,55,5,1,126342962242,0,3])) ++ (([51,4178392170,39,13329656445321,23,619652658545,63,6,1,125507283808,0,3,55,5014070604,47,7509561182376,31,743583190254,67,3,1,1377195418973,0,1,3,376521851424,71,4,1,1376359740539,0,2,67,3342713736,7,502029135232,79,5,1,1375524062105,0,2,71,4178392170,15,627536419040,83,4] ++ [1,125601888577,0,2,67,12078062914925,19,502029135232,87,5,1,124766210143,0,3,83,4178392170,71,13329656445321,23,627536419040,95,6,1,123930531709,0,3,87,5014070604,79,7509561182376,31,753043702848,99,4,1,1253264887264,0,2,67,495722126836,35,502029135232,103,5,1,1252429208830,0,3]) ++ ([99,4178392170,71,619652658545,39,627536419040,111,6,1,1251593530396,0,3,103,5014070604,79,743583190254,47,753043702848,115,5,1,1671356868,0,3,99,13329656445321,83,619652658545,51,627536419040,119,6,1,835678434,0,4,115,5014070604,103,14581249975717,87,743583190254,55,753043702848,127,7,1,0] ++ [0,4,119,5849749038,111,8761154712772,95,867513721963,63,878550986656])))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,35,39,47,51,55,63,67,71,79,83,87,95,99,103,111,115,119,127],29,127,-9808308219414,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1031456988635,0,5995213577075,[],[0,1,2,3,5,7,13,15,19,23,31,35,39,47,51,55,63,67,71,79,83,87,95,99,103,111,115,119,127]⟩] (HAppend.hAppend [⟨1,1030621310201,0,5994377898641,[(0, 835678434)],[1,3,5,7,13,15,19,23,31,35,39,47,51,55,63,67,71,79,83,87,95,99,103,111,115,119,127]⟩] [⟨2,1030621310201,0,6940212040669,[(0, 835678434)],[2,3,7,15,19,23,31,35,39,47,51,55,63,67,71,79,83,87,95,99,103,111,115,119,127]⟩])) (HAppend.hAppend [⟨3,1502702702781,0,7884374825829,[(2, -944162785160),(1, -944162785160)],[3,7,15,19,23,31,35,39,47,51,55,63,67,71,79,83,87,95,99,103,111,115,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1029785631767,0,5992706541773,[(1, 1671356868)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1501867024347,0,7881867790527,[(5, -1416244177740),(3, 2507035302)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,1028949953333,0,5990199506471,[(5, 2507035302)],[13,15,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,1501031345913,0,7878525076791,[(13, -1888325570320),(7, 3342713736)],[15,31,47,63,79,95,111,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,251109172385,0,1132545613419,[(3, 10826469384529)],[19,23,31,51,55,63,83,87,95,115,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨9,250273493951,0,1376969358332,[(19, 3342713736),(7, 12078062914925)],[23,31,55,63,87,95,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,249437815517,0,1620557424811,[(23, 4178392170),(15, 6257967651980)],[31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,1378772171072,0,8395633274938,[(3, 371791595127)],[35,39,47,51,55,63,99,103,111,115,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,1377936492638,0,8392290561202,[(35, 3342713736),(7, 495722126836)],[39,47,55,63,103,111,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,1377100814204,0,8388112169032,[(39, 4178392170),(15, 619652658545)],[47,63,111,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,127178640676,0,638400238682,[(35, 12078062914925),(19, 495722126836)],[51,55,63,115,119,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,126342962242,0,758893451886,[(51, 4178392170),(39, 13329656445321),(23, 619652658545)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,125507283808,0,878550986656,[(55, 5014070604),(47, 7509561182376),(31, 743583190254)],[63,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,1377195418973,0,8384596010245,[(3, 376521851424)],[67,71,79,83,87,95,99,103,111,115,119,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,1376359740539,0,8381253296509,[(67, 3342713736),(7, 502029135232)],[71,79,87,95,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,1375524062105,0,8377074904339,[(71, 4178392170),(15, 627536419040)],[79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨20,125601888577,0,630516478187,[(67, 12078062914925),(19, 502029135232)],[83,87,95,115,119,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,124766210143,0,749432939292,[(83, 4178392170),(71, 13329656445321),(23, 627536419040)],[87,95,119,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,123930531709,0,867513721963,[(87, 5014070604),(79, 7509561182376),(31, 753043702848)],[95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,1253264887264,0,8770347175546,[(67, 495722126836),(35, 502029135232)],[99,103,111,115,119,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨24,1252429208830,0,8766168783376,[(99, 4178392170),(71, 619652658545),(39, 627536419040)],[103,111,119,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,1251593530396,0,8761154712772,[(103, 5014070604),(79, 743583190254),(47, 753043702848)],[111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,1671356868,0,10863819642,[(99, 13329656445321),(83, 619652658545),(51, 627536419040)],[115,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,835678434,0,5849749038,[(115, 5014070604),(103, 14581249975717),(87, 743583190254),(55, 753043702848)],[119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,0,0,0,[(119, 5849749038),(111, 8761154712772),(95, 867513721963),(63, 878550986656)],[127]⟩]))))))).toArray,[1,2,3,5,7,13,15,19,23,31,35,39,47,51,55,63,67,71,79,83,87,95,99,103,111,115,119]⟩
def initial : Sparse.Cells := [(28, 150, 174825520186616),(27, 54, 167894644650924),(26, 12, 27890146210236),(25, 32, -311382948029935),(24, 14, -137205646588083),(23, 4, -39514411887322),(22, 32, -8999074152093),(21, 14, 26074787443850),(20, 4, 4559625267660),(19, 9, -93828611944232),(18, 5, -51957756059792),(17, 2, -20750226949432),(16, 32, -9234010214844),(15, 14, 25984912574207),(14, 4, 4537550738274),(13, 9, -93888528523994),(12, 5, -51986137597574),(11, 2, -20759687462026),(10, 9, -15678890607183),(9, 5, 3670240345497),(8, 2, 149668116778),(7, 4, -44401893521450),(6, 1, -9803294148810),(5, 3, -32720301943528),(4, 1, -9805801184112),(3, 2, -21503270652280),(2, 1, -9807472540980),(1, 1, -9807472540980),(0, 1, -9808308219414)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,20,[]⟩,⟨2,10,[]⟩,⟨3,9,[]⟩,⟨5,11,[]⟩,⟨7,6,[]⟩,⟨13,8,[]⟩,⟨15,4,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨35,3,[]⟩,⟨39,2,[]⟩,⟨47,1,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨67,3,[]⟩]
def batchB017 : List Choice := [⟨71,2,[]⟩,⟨79,1,[]⟩,⟨83,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨99,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨115,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB017)⟩
end NOTTKernel.R07430

namespace NOTTKernel.R07430
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07430

namespace NOTTKernel.R07430
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07430

namespace NOTTKernel.R07430
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07430

namespace NOTTKernel.R07430
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07430

namespace NOTTKernel.R07430
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB017 : batchB017.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07430

namespace NOTTKernel.R07430
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB017)
end NOTTKernel.R07430

namespace NOTTKernel.R07430
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,3,3],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07430
