import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00550
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,15,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10029117647355,[],[[35131019008330000,7,2,3],[56948232368500000,3,4,5,4],[771181847749000000000,5,3,5],[26493338481230000,7,5,6],[249690007960900000,6,6],[41596639080000000,1,0],[41596639080000000,1,1],[41596639080000000,1,2],[41596639080000000,1,3],[41596639080000000,1,4],[41596639080000000,1,5],[41596639080000000,1,6]]⟩
def wire : List Int := (([7,3,-19016212924811,31,0,0,0,2526017726961,0,0,1,1,1,5056925023610,0,1,0,-2530907296649,2,1,1,2574819919156,0,1,0,-48802192195,3,2,1,5105727215805,0,2,2,-5061814593298,1,-97604384390,5,2,1,666481981417,0,1,1,8780886084386,7,3,1,715284173612] ++ ([0,2,5,-146406576585,3,13171329126579,9,2,1,7023503565037,0,1,1,-3933157082854,11,3,1,7072305757232,0,2,9,-146406576585,3,-5899735624281,13,3,1,2633060522844,0,2,9,13171329126579,5,-5899735624281,15,4,1,2681862715039,0,3,13,-195208768780,11,17561772168772,7,-7866314165708,18,2] ++ [1,1948216075461,0,1,2,1253207687390,19,3,1,4479123372110,0,2,18,-7592721889947,3,1879811531085,23,4,1,88680329917,0,2,19,17561772168772,7,2506415374780,27,4,1,6445701913537,0,2,19,-7866314165708,11,2506415374780,31,5,1,2055258871344,0,3,27,21952215210965,23,-9832892707135,15,3133019218475])) ++ (([47,5,1,710541446492,0,1,15,9856606342735,63,6,1,83937602797,0,2,47,3759623062170,31,11827927611282,65,2,1,4972987420813,0,1,1,167875205594,67,3,1,5021789613008,0,2,65,-146406576585,3,251812808391,69,3,1,582544378620,0,2,65,13171329126579,5,251812808391,71,4] ++ [1,631346570815,0,3,69,-195208768780,67,17561772168772,7,335750411188,73,3,1,6939565962240,0,2,65,-5899735624281,9,251812808391,75,4,1,6988368154435,0,3,73,-195208768780,67,-7866314165708,11,335750411188,77,4,1,2549122920047,0,3,73,17561772168772,69,-7866314165708,13,335750411188,79,5,1,2597925112242]) ++ ([0,4,77,-244010960975,75,21952215210965,71,-9832892707135,15,419688013985,83,4,1,4395185769313,0,2,67,2506415374780,19,335750411188,87,5,1,4742727120,0,3,83,21952215210965,71,3133019218475,23,419688013985,91,5,1,6361764310740,0,3,83,-9832892707135,75,3133019218475,27,419688013985,95,6,1,1971321268547] ++ [0,4,91,26342658253158,87,-11799471248562,79,3759623062170,31,503625616782,111,6,1,626603843695,0,2,79,11827927611282,47,503625616782,127,7,1,0,0,3,111,4386226905865,95,13799248879829,63,587563219579])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,47,63,65,67,69,71,73,75,77,79,83,87,91,95,111,127],31,127,-19016212924811,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2526017726961,0,11029453231184,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,47,63,65,67,69,71,73,75,77,79,83,87,91,95,111,127]⟩] (HAppend.hAppend [⟨1,5056925023610,0,13560360527833,[(0, -2530907296649)],[1,3,5,7,9,11,13,15,19,23,27,31,47,63,65,67,69,71,73,75,77,79,83,87,91,95,111,127]⟩] [⟨2,2574819919156,0,13035395553313,[(0, -48802192195)],[2,3,7,11,15,18,19,23,27,31,47,63,67,71,75,79,83,87,91,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5105727215805,0,18097210146611,[(2, -5061814593298),(1, -97604384390)],[3,7,11,15,19,23,27,31,47,63,67,71,75,79,83,87,91,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,666481981417,0,4779474443447,[(1, 8780886084386)],[5,7,13,15,23,31,47,63,69,71,77,79,87,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,715284173612,0,4925881020032,[(5, -146406576585),(3, 13171329126579)],[7,15,23,31,47,63,71,79,87,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,7023503565037,0,27179912982283,[(1, -3933157082854)],[9,11,13,15,27,31,47,63,73,75,77,79,91,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,7072305757232,0,31765564793256,[(9, -146406576585),(3, -5899735624281)],[11,15,27,31,47,63,75,79,91,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2633060522844,0,14008583855704,[(9, 13171329126579),(5, -5899735624281)],[13,15,31,47,63,77,79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,2681862715039,0,14203792624484,[(13, -195208768780),(11, 17561772168772),(7, -7866314165708)],[15,31,47,63,79,95,111,127]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,1948216075461,0,12388515924077,[(2, 1253207687390)],[18,19,23,27,31,63,83,87,91,95,127]⟩] [⟨11,4479123372110,0,19981237814024,[(18, -7592721889947),(3, 1879811531085)],[19,23,27,31,63,83,87,91,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,88680329917,0,2419465645252,[(19, 17561772168772),(7, 2506415374780)],[23,31,63,87,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,6445701913537,0,34367706041826,[(19, -7866314165708),(11, 2506415374780)],[27,31,63,91,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,2055258871344,0,12415490830861,[(27, 21952215210965),(23, -9832892707135),(15, 3133019218475)],[31,63,95,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,710541446492,0,4347186281749,[(15, 9856606342735)],[47,63,111,127]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,83937602797,0,587563219579,[(47, 3759623062170),(31, 11827927611282)],[63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,4972987420813,0,18108917207541,[(1, 167875205594)],[65,67,69,71,73,75,77,79,83,87,91,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,5021789613008,0,22694569018514,[(65, -146406576585),(3, 251812808391)],[67,71,75,79,83,87,91,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,582544378620,0,4937588080962,[(65, 13171329126579),(5, 251812808391)],[69,71,77,79,87,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨20,631346570815,0,5132796849742,[(69, -195208768780),(67, 17561772168772),(7, 335750411188)],[71,79,87,95,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,6939565962240,0,33531915724944,[(65, -5899735624281),(9, 251812808391)],[73,75,77,79,91,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨22,6988368154435,0,38166369728112,[(73, -195208768780),(67, -7866314165708),(11, 335750411188)],[75,79,91,95,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,2549122920047,0,15970143556172,[(73, 17561772168772),(69, -7866314165708),(13, 335750411188)],[77,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨24,2597925112242,0,16214154517147,[(77, -244010960975),(75, 21952215210965),(71, -9832892707135),(15, 419688013985)],[79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨25,4395185769313,0,23951992842232,[(67, 2506415374780),(19, 335750411188)],[83,87,91,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,4742727120,0,1999777631267,[(83, 21952215210965),(71, 3133019218475),(23, 419688013985)],[87,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,6361764310740,0,40141907132987,[(83, -9832892707135),(75, 3133019218475),(27, 419688013985)],[91,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨28,1971321268547,0,13799248879829,[(91, 26342658253158),(87, -11799471248562),(79, 3759623062170),(31, 503625616782)],[95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,626603843695,0,4386226905865,[(79, 11827927611282),(47, 503625616782)],[111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,0,0,0,[(111, 4386226905865),(95, 13799248879829),(63, 587563219579)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,18,19,23,27,31,47,63,65,67,69,71,73,75,77,79,83,87,91,95,111]⟩
def initial : Sparse.Cells := [(30, 156, 521719273815832),(29, 38, -75247144211572),(28, 90, -829479133473000),(27, 20, -549273327985140),(26, 20, -72496709213640),(25, 6, -125683543507466),(24, 30, -395148620536440),(23, 6, -84142283464626),(22, 8, -225480843674628),(21, 2, -52507445136070),(20, 8, -66555304084128),(19, 2, -20722337217970),(18, 3, -66793580291823),(17, 1, -21379245015866),(16, 28, 1384759744712),(15, 8, -38965356947848),(14, 20, -226285420030440),(13, 6, -166693866391946),(12, 6, -39553434719546),(11, 3, -67416460573547),(10, 1, -17811807429616),(9, 8, -117818207689728),(8, 2, -30974917939090),(7, 3, -83197709445615),(6, 1, -25480277304314),(5, 3, -32341536776655),(4, 1, -12766234137074),(3, 2, -45771554316154),(2, 1, -19065015117006),(1, 1, -21547120221460),(0, 1, -19016212924811)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,46,[]⟩,⟨2,16,[]⟩,⟨3,14,[]⟩]
def batchB003 : List Choice := [⟨5,60,[]⟩,⟨7,20,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨18,5,[]⟩]
def batchB010 : List Choice := [⟨19,4,[]⟩,⟨23,4,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨65,7,[]⟩,⟨67,2,[]⟩,⟨69,10,[]⟩,⟨71,4,[]⟩,⟨73,0,[]⟩,⟨75,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨83,0,[]⟩,⟨87,1,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB010))⟩
end NOTTKernel.R00550

namespace NOTTKernel.R00550
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00550

namespace NOTTKernel.R00550
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00550

namespace NOTTKernel.R00550
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00550

namespace NOTTKernel.R00550
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00550

namespace NOTTKernel.R00550
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00550

namespace NOTTKernel.R00550
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00550

namespace NOTTKernel.R00550
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB010))
end NOTTKernel.R00550

namespace NOTTKernel.R00550
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,15,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00550
