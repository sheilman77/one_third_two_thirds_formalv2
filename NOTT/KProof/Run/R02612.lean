import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02612
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,7,7,103],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10018046878871,[],[[37475469899900000,0,4,5],[126793701876700000,4,3,4],[197833962392000000,4,4,5],[31894843291570000,7,5,6],[19805954837790000000,1,7],[1211144705236000000000,5,6,7],[22558598590000000,1,0],[22558598590000000,1,1],[22558598590000000,1,2],[22558598590000000,1,3],[22558598590000000,1,4],[22558598590000000,1,5],[22558598590000000,1,6]]⟩
def wire : List Int := (([8,2,-16423015552556,30,0,0,0,1996386502789,0,0,1,1,0,2086436457897,0,1,0,-90049955108,2,1,1,1994130642930,0,1,0,2255859859,3,2,1,2320509537626,0,2,2,-652757789392,1,-468146159458,5,2,1,2084180598038,0,1,1,4511719718,7,3,1,4466167837637] ++ ([0,2,5,-7145961718797,3,-6436974900033,9,2,1,723937764305,0,1,1,2724997387184,11,3,1,958010844034,0,2,9,-702219239187,3,4087496080776,13,3,1,721681904446,0,2,9,6767579577,5,4087496080776,15,4,1,3103669144045,0,3,13,-9527948958396,11,-8582633200044,7,5449994774368,19,3] ++ [1,1371522133027,0,1,3,2846962213797,23,4,1,3517180433038,0,2,19,-8582633200044,7,3795949618396,27,4,1,9023439435,0,2,19,5449994774368,11,3795949618396,31,5,1,2154681739446,0,3,27,-10728291500055,23,6812493467960,15,4744937022995,39,4,1,2315997817908,0,1,7,8975434777915,47,5])) ++ (([1,953499124316,0,2,39,6812493467960,15,11125604797644,55,5,1,1367010413309,0,2,39,4744937022995,23,10750850098645,63,6,1,4511719717,0,3,55,8174992161552,47,5693924427594,31,12901020118374,71,4,1,5231106896463,0,1,7,-3059756235304,79,5,1,3868608202871,0,2,71,6812493467960,15,-3824695294130] ++ [87,5,1,4282119491864,0,2,71,4744937022995,23,-3824695294130,95,6,1,2919620798272,0,3,87,8174992161552,79,5693924427594,31,-4589634352956,103,5,1,3080936876734,0,2,71,11125604797644,39,-3824695294130,111,6,1,1718438183142,0,3,103,8174992161552,79,13275774817373,47,-4589634352956,119,6,1,2131949472135]) ++ ([0,3,103,5693924427594,87,12901020118374,55,-4589634352956,127,7,1,769450778543,0,4,119,9537490855144,111,6642911832193,95,15051190138103,63,-5354573411782,231,6,1,2311486098191,0,1,103,4616704671258,239,7,1,948987404599,0,2,231,9537490855144,111,5386155449801,247,7,1,1362498693592,0,2,231,6642911832193] ++ [119,5386155449801,255,8,1,0,0,3,247,10899989548736,239,7591899236792,127,6155606228344])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255],30,255,-16423015552556,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1996386502789,0,8702439246166,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩] (HAppend.hAppend [⟨1,2086436457897,0,8792489201274,[(0, -90049955108)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩] [⟨2,1994130642930,0,10204449344661,[(0, 2255859859)],[2,3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2320509537626,0,10857207134053,[(2, -652757789392),(1, -468146159458)],[3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2084180598038,0,12180109164180,[(1, 4511719718)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,4466167837637,0,22282885490031,[(5, -7145961718797),(3, -6436974900033)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,723937764305,0,6067491814090,[(1, 2724997387184)],[9,11,13,15,27,31,47,63,79,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,958010844034,0,6769711053277,[(9, -702219239187),(3, 4087496080776)],[11,15,27,31,47,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,721681904446,0,8092613083404,[(9, 6767579577),(5, 4087496080776)],[13,15,31,47,63,79,95,111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3103669144045,0,17620562041800,[(13, -9527948958396),(11, -8582633200044),(7, 5449994774368)],[15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,1371522133027,0,8423756209249,[(3, 2846962213797)],[19,23,27,31,55,63,87,95,119,127,247,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨11,3517180433038,0,19726875076759,[(19, -8582633200044),(7, 3795949618396)],[23,31,55,63,87,95,119,127,247,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,9023439435,0,2973761434881,[(19, 5449994774368),(11, 3795949618396)],[27,31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,2154681739446,0,13702052934936,[(27, -10728291500055),(23, 6812493467960),(15, 4744937022995)],[31,63,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,2315997817908,0,13307450712116,[(7, 8975434777915)],[39,47,55,63,103,111,119,127,231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,953499124316,0,6494957244156,[(39, 6812493467960),(15, 11125604797644)],[47,63,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,1367010413309,0,8976024978114,[(39, 4744937022995),(23, 10750850098645)],[55,63,119,127,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,4511719717,0,801032816562,[(55, 8174992161552),(47, 5693924427594),(31, 12901020118374)],[63,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,5231106896463,0,32099115019733,[(7, -3059756235304)],[71,79,87,95,103,111,119,127,231,239,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,3868608202871,0,26074292877910,[(71, 6812493467960),(15, -3824695294130)],[79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,4282119491864,0,28594117201862,[(71, 4744937022995),(23, -3824695294130)],[87,95,119,127,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,2919620798272,0,21206796366447,[(87, 8174992161552),(79, 5693924427594),(31, -4589634352956)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,3080936876734,0,20973510222089,[(71, 11125604797644),(39, -3824695294130)],[103,111,119,127,231,239,247,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,1718438183142,0,12798518060537,[(103, 8174992161552),(79, 13275774817373),(47, -4589634352956)],[111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,2131949472135,0,15693097083488,[(103, 5693924427594),(87, 12901020118374),(55, -4589634352956)],[119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,769450778543,0,6155606228344,[(119, 9537490855144),(111, 6642911832193),(95, 15051190138103),(63, -5354573411782)],[127,255]⟩] (List.replicate 103 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,2311486098191,0,17129390091936,[(103, 4616704671258)],[231,239,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,948987404599,0,7591899236792,[(231, 9537490855144),(111, 5386155449801)],[239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,1362498693592,0,10899989548736,[(231, 6642911832193),(119, 5386155449801)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,0,0,0,[(247, 10899989548736),(239, 7591899236792),(127, 6155606228344)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247]⟩
def initial : Sparse.Cells := [(29, 186, 317947270307590),(28, 28, -186087288510830),(27, 34, -178054122655404),(26, 6, -73816396746117),(25, 124, -644530772256368),(24, 22, -270623782653493),(23, 28, -312275023634579),(22, 6, -101516624773665),(21, 37, -697878084609033),(20, 8, -189372545286134),(19, 11, -255531935356331),(18, 3, -79762463161932),(17, 37, -118355030347712),(16, 8, -80389245282602),(15, 11, -99823961582482),(14, 3, -43656890122275),(13, 18, -298393291609310),(12, 5, -46442990665019),(11, 5, -104721416722537),(10, 2, -28360804721617),(9, 8, -165609390245239),(8, 2, -26202358248073),(7, 3, -40370024347326),(6, 1, -13788068120480),(5, 3, -70583194456020),(4, 1, -16508553787946),(3, 2, -34054729149211),(2, 1, -16420759692697),(1, 1, -16513065507664),(0, 1, -16423015552556)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,26,[]⟩,⟨3,20,[]⟩,⟨5,10,[]⟩,⟨7,0,[]⟩,⟨9,32,[]⟩]
def batchB005 : List Choice := [⟨11,17,[]⟩,⟨13,7,[]⟩,⟨15,4,[]⟩,⟨19,11,[]⟩,⟨23,4,[]⟩,⟨27,6,[]⟩,⟨31,2,[]⟩,⟨39,6,[]⟩,⟨47,4,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨231,0,[]⟩,⟨239,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R02612

namespace NOTTKernel.R02612
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02612

namespace NOTTKernel.R02612
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02612

namespace NOTTKernel.R02612
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02612

namespace NOTTKernel.R02612
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02612

namespace NOTTKernel.R02612
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02612

namespace NOTTKernel.R02612
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R02612

namespace NOTTKernel.R02612
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,7,7,103],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02612
