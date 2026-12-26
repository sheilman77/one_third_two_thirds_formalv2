import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08745
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,15,47,175],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10015343046946,[],[[352890399419100000,4,4,5],[160078322759500000,4,6,7],[913879073545000000000,5,5,7],[39564337046690000000,32,8,100,997,9970,5],[17047829940000000,1,0],[17047829940000000,1,1],[17047829940000000,1,2],[17047829940000000,1,3],[17047829940000000,1,4],[17047829940000000,1,5],[17047829940000000,1,6],[17047829940000000,1,7],[17047829940000000,1,8]]⟩
def wire : List Int := (([9,7,-37548290463590,26,0,0,0,3971776751611,0,0,1,1,0,3970071968617,0,1,0,1704782994,2,1,0,3970071968617,0,1,0,1704782994,3,2,1,3968367185623,0,2,2,3409565988,1,3409565988,5,2,1,4225271396401,0,1,1,-510398855568,7,3,1,4223566613407] ++ ([0,2,5,5114348982,3,-765598283352,11,3,1,5137445686952,0,1,3,-3507235503987,15,4,1,5509182133705,0,2,11,-1486945787012,7,-5142462081192,21,3,1,437758408439,0,1,5,11362538963886,23,4,1,436053625445,0,2,21,6819131976,7,15150051951848,31,5,1,1721669145743,0,2] ++ [23,-6428077601490,15,18937564939810,43,4,1,6579982540282,0,1,11,-5770147413320,47,5,1,7068256006004,0,2,43,-2441367328610,15,-7795369361495,63,6,1,3280743018042,0,2,47,22725077927772,31,-9354443233794,79,5,1,3790157104148,0,1,15,8595125147785,95,6,1,2644116186,0,2,79,22725077927772])) ++ ([31,10314150177342,111,6,1,5349230976447,0,2,79,-9354443233794,47,10314150177342,127,7,1,1561717988485,0,3,111,26512590915734,95,-10913517106093,63,12033175206899,175,6,1,9464676505182,0,1,47,-14378522995068,191,7,1,5677163517220,0,2,175,26512590915734,63,-16774943494246,239,7,1,7745651475625,0,2] ++ ([175,12033175206899,111,-16774943494246,255,8,1,3958138487663,0,3,239,30300103903696,191,13752200236456,127,-19171363993424,431,7,1,5506538017519,0,1,175,27706969413641,447,8,1,1719025029557,0,2,431,30300103903696,191,31665107901304,495,8,1,3787512987962,0,2,431,13752200236456,239,31665107901304,511,9,1,0] ++ [0,3,495,34087616891658,447,15471225266013,255,35623246388967])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,175,191,239,255,431,447,495,511],26,511,-37548290463590,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3971776751611,0,20285101888590,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,175,191,239,255,431,447,495,511]⟩] (HAppend.hAppend [⟨1,3970071968617,0,20283397105596,[(0, 1704782994)],[1,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,175,191,239,255,431,447,495,511]⟩] [⟨2,3970071968617,0,23812301099786,[(0, 1704782994)],[2,3,7,11,15,23,31,43,47,63,79,95,111,127,175,191,239,255,431,447,495,511]⟩])) (HAppend.hAppend [⟨3,3968367185623,0,23808891533798,[(2, 3409565988),(1, 3409565988)],[3,7,11,15,23,31,43,47,63,79,95,111,127,175,191,239,255,431,447,495,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4225271396401,0,20793795961164,[(1, -510398855568)],[5,7,15,21,23,31,47,63,79,95,111,127,175,191,239,255,431,447,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4223566613407,0,24574489817150,[(5, 5114348982),(3, -765598283352)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255,431,447,495,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,5137445686952,0,33303134619590,[(3, -3507235503987)],[11,15,31,43,47,63,79,95,111,127,175,191,239,255,431,447,495,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,5509182133705,0,34790080406602,[(11, -1486945787012),(7, -5142462081192)],[15,31,47,63,79,95,111,127,175,191,239,255,431,447,495,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,437758408439,0,9431256997278,[(5, 11362538963886)],[21,23,31,63,95,127,191,255,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,436053625445,0,9424437865302,[(21, 6819131976),(7, 15150051951848)],[23,31,63,95,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1721669145743,0,15852515466792,[(23, -6428077601490),(15, 18937564939810)],[31,63,95,127,191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨11,6579982540282,0,48768768201604,[(11, -5770147413320)],[43,47,63,111,127,175,191,239,255,431,447,495,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,7068256006004,0,51210135530214,[(43, -2441367328610),(15, -7795369361495)],[47,63,111,127,175,191,239,255,431,447,495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,3280743018042,0,28485057602442,[(47, 22725077927772),(31, -9354443233794)],[63,127,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,3790157104148,0,28263443217222,[(15, 8595125147785)],[79,95,111,127,239,255,495,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨15,2644116186,0,5538365289450,[(79, 22725077927772),(31, 10314150177342)],[95,127,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,5349230976447,0,42964473311277,[(79, -9354443233794),(47, 10314150177342)],[111,127,239,255,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,1561717988485,0,16451882395543,[(111, 26512590915734),(95, -10913517106093),(63, 12033175206899)],[127,255,511]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend [⟨18,9464676505182,0,73478298583350,[(47, -14378522995068)],[175,191,239,255,431,447,495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,5677163517220,0,47136333167317,[(175, 26512590915734),(63, -16774943494246)],[191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨20,7745651475625,0,65752724792962,[(175, 12033175206899),(111, -16774943494246)],[239,255,495,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,3958138487663,0,35623246388967,[(239, 30300103903696),(191, 13752200236456),(127, -19171363993424)],[255,511]⟩] (HAppend.hAppend (List.replicate 175 (default : Site)) [⟨22,5506538017519,0,45771329169709,[(175, 27706969413641)],[431,447,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,1719025029557,0,15471225266013,[(431, 30300103903696),(191, 31665107901304)],[447,511]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend [⟨24,3787512987962,0,34087616891658,[(431, 13752200236456),(239, 31665107901304)],[495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,0,0,0,[(495, 34087616891658),(447, 15471225266013),(255, 35623246388967)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,175,191,239,255,431,447,495]⟩
def initial : Sparse.Cells := [(25, 140, 428137719788020),(24, 26, -631300897663950),(23, 30, -374997284099054),(22, 7, -259373094636406),(21, 84, -2908331592285702),(20, 19, -1069830254807512),(19, 23, -1056022398518512),(18, 7, -453321880531893),(17, 42, -869284230844582),(16, 12, -499441278792960),(15, 14, -207846048376691),(14, 5, -172195894298967),(13, 16, -519889558488821),(12, 7, -352672219566417),(11, 2, -93641118063830),(10, 9, -242102895312662),(9, 4, -95906889567860),(8, 1, -26694445572278),(7, 5, -215171520037892),(6, 2, -82100823237190),(5, 3, -114669418983102),(4, 1, -38056984536164),(3, 2, -75086352229216),(2, 1, -37546585680596),(1, 1, -37546585680596),(0, 1, -37548290463590)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,58,[]⟩]
def batchB001 : List Choice := [⟨5,85,[]⟩]
def batchB002 : List Choice := [⟨7,41,[]⟩,⟨11,12,[]⟩,⟨15,14,[]⟩]
def batchB005 : List Choice := [⟨21,65,[]⟩,⟨23,27,[]⟩]
def batchB007 : List Choice := [⟨31,10,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,2,[]⟩,⟨79,6,[]⟩,⟨95,4,[]⟩,⟨111,2,[]⟩,⟨127,1,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨495,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB005 batchB007)))⟩
end NOTTKernel.R08745

namespace NOTTKernel.R08745
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08745

namespace NOTTKernel.R08745
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08745

namespace NOTTKernel.R08745
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08745

namespace NOTTKernel.R08745
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08745

namespace NOTTKernel.R08745
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08745

namespace NOTTKernel.R08745
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08745

namespace NOTTKernel.R08745
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08745

namespace NOTTKernel.R08745
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08745

namespace NOTTKernel.R08745
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB005 passB007)))
end NOTTKernel.R08745

namespace NOTTKernel.R08745
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,15,47,175],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08745
