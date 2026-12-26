import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02330
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,5,13,79],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003365352327,[],[[271627946154200000,0,2,3],[303246653545200000,0,4,5],[380291941617200000,0,5,6],[4487552558740000000,1,7],[4206690410000000,1,0],[4206690410000000,1,1],[4206690410000000,1,2],[4206690410000000,1,3],[4206690410000000,1,4],[4206690410000000,1,5],[4206690410000000,1,6]]⟩
def wire : List Int := (([8,2,-7403523455776,30,0,0,0,451699939161,0,0,1,1,0,451279270120,0,1,0,420669041,2,1,1,451279270120,0,1,0,420669041,3,2,1,450858601079,0,2,2,841338082,1,841338082,5,2,1,450858601079,0,1,1,841338082,7,3,1,450437932038] ++ ([0,2,5,1262007123,3,1262007123,9,2,1,450858601079,0,1,1,2717120799624,11,3,1,450437932038,0,2,9,1262007123,3,2717541468665,13,3,1,450437932038,0,2,9,1262007123,5,1262007123,15,4,1,450017262997,0,3,13,1682676164,11,1682676164,7,1682676164,19,3] ++ [1,450437932038,0,1,3,1262007123,23,4,1,450017262997,0,2,19,1682676164,7,1682676164,27,4,1,450017262997,0,2,19,2717962137706,11,1682676164,31,5,1,449596593956,0,3,27,2103345205,23,2103345205,15,2103345205,37,3,1,450437932038,0,1,5,3033728542575,39,4])) ++ (([1,450017262997,0,2,37,1682676164,7,3034149211616,45,4,1,450017262997,0,2,37,1682676164,13,3034149211616,47,5,1,449596593956,0,3,45,2103345205,39,2103345205,15,3034569880657,55,5,1,449596593956,0,2,39,2103345205,23,2103345205,63,6,1,449175924915,0,3,55,2524014246] ++ [47,2524014246,31,2524014246,77,4,1,450017262997,0,1,13,3804602092336,79,5,1,449596593956,0,2,77,2103345205,15,3805022761377,95,6,1,449175924915,0,2,79,2524014246,31,3805443430418,109,5,1,449596593956,0,2,77,3034569880657,45,2103345205,111,6,1,449175924915,0,3]) ++ ([109,2524014246,79,3034990549698,47,2524014246,127,7,1,448755255874,0,3,111,2944683287,95,2944683287,63,2944683287,207,6,1,841338082,0,1,79,2692531535244,223,7,1,420669041,0,2,207,2944683287,95,3141286791118,239,7,1,420669041,0,2,207,3035411218739,111,3141286791118,255,8] ++ [1,0,0,3,239,3365352328,223,3365352328,127,3590042046992])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,77,79,95,109,111,127,207,223,239,255],30,255,-7403523455776,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,451699939161,0,3601820780140,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,77,79,95,109,111,127,207,223,239,255]⟩] (HAppend.hAppend [⟨1,451279270120,0,3601400111099,[(0, 420669041)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,77,79,95,109,111,127,207,223,239,255]⟩] [⟨2,451279270120,0,3601400111099,[(0, 420669041)],[2,3,7,11,15,19,23,27,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,450858601079,0,3600558773017,[(2, 841338082),(1, 841338082)],[3,7,11,15,19,23,27,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,450858601079,0,3600558773017,[(1, 841338082)],[5,7,13,15,23,31,37,39,45,47,55,63,77,79,95,109,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,450437932038,0,3599296765894,[(5, 1262007123),(3, 1262007123)],[7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,450858601079,0,3600558773017,[(1, 2717120799624)],[9,11,13,15,27,31,45,47,63,77,79,95,109,111,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,450437932038,0,3599296765894,[(9, 1262007123),(3, 2717541468665)],[11,15,27,31,47,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,450437932038,0,3599296765894,[(9, 1262007123),(5, 1262007123)],[13,15,31,45,47,63,77,79,95,109,111,127,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,450017262997,0,3597614089730,[(13, 1682676164),(11, 1682676164),(7, 1682676164)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,450437932038,0,3599296765894,[(3, 1262007123)],[19,23,27,31,55,63,95,127,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨11,450017262997,0,3597614089730,[(19, 1682676164),(7, 1682676164)],[23,31,55,63,95,127,223,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,450017262997,0,3597614089730,[(19, 2717962137706),(11, 1682676164)],[27,31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,449596593956,0,3595510744525,[(27, 2103345205),(23, 2103345205),(15, 2103345205)],[31,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,450437932038,0,3150962179061,[(5, 3033728542575)],[37,39,45,47,55,63,109,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,450017262997,0,3149279502897,[(37, 1682676164),(7, 3034149211616)],[39,47,55,63,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨16,450017262997,0,3149279502897,[(37, 1682676164),(13, 3034149211616)],[45,47,63,109,111,127,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,449596593956,0,3147176157692,[(45, 2103345205),(39, 2103345205),(15, 3034569880657)],[47,63,111,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,449596593956,0,3595510744525,[(39, 2103345205),(23, 2103345205)],[55,63,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,449175924915,0,3592986730279,[(55, 2524014246),(47, 2524014246),(31, 2524014246)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨20,450017262997,0,2700944916064,[(13, 3804602092336)],[77,79,95,109,111,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,449596593956,0,2698841570859,[(77, 2103345205),(15, 3805022761377)],[79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,449175924915,0,3144652143446,[(79, 2524014246),(31, 3805443430418)],[95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨23,449596593956,0,3147176157692,[(77, 3034569880657),(45, 2103345205)],[109,111,127,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,449175924915,0,3144652143446,[(109, 2524014246),(79, 3034990549698),(47, 2524014246)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨25,448755255874,0,3590042046992,[(111, 2944683287),(95, 2944683287),(63, 2944683287)],[127,255]⟩] (List.replicate 79 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,841338082,0,6310035615,[(79, 2692531535244)],[207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,420669041,0,3365352328,[(207, 2944683287),(95, 3141286791118)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,420669041,0,3365352328,[(207, 3035411218739),(111, 3141286791118)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,0,0,0,[(239, 3365352328),(223, 3365352328),(127, 3590042046992)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,77,79,95,109,111,127,207,223,239]⟩
def initial : Sparse.Cells := [(29, 178, 135978836576778),(28, 40, 76520188959868),(27, 38, 30007602353218),(26, 10, 4563772620260),(25, 100, -329815656917092),(24, 30, -52636299581322),(23, 5, -8785336668117),(22, 28, -62541647251216),(21, 10, -22361542732180),(20, 2, -4476515236846),(19, 42, -214932178413254),(18, 9, -54445054639641),(17, 15, -51889805962925),(16, 3, -10384271228200),(15, 4, -17467400919656),(14, 1, -4368532906078),(13, 18, -108703326409020),(12, 5, -23415186519120),(11, 5, -36996583826830),(10, 2, -14801998883060),(9, 8, -48329416276760),(8, 2, -12085719421518),(7, 3, -14054159939964),(6, 1, -4685981987111),(5, 3, -22202998324590),(4, 1, -7402261448653),(3, 2, -14804522897306),(2, 1, -7403102786735),(1, 1, -7403102786735),(0, 1, -7403523455776)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,116,[]⟩]
def batchB001 : List Choice := [⟨3,61,[]⟩]
def batchB002 : List Choice := [⟨5,53,[]⟩,⟨7,24,[]⟩]
def batchB004 : List Choice := [⟨9,22,[]⟩,⟨11,6,[]⟩,⟨13,11,[]⟩,⟨15,6,[]⟩,⟨19,24,[20]⟩,⟨23,13,[]⟩,⟨27,6,[]⟩]
def batchB011 : List Choice := [⟨31,4,[]⟩,⟨37,6,[]⟩,⟨39,4,[]⟩,⟨45,3,[]⟩,⟨47,2,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB011)))⟩
end NOTTKernel.R02330

namespace NOTTKernel.R02330
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02330

namespace NOTTKernel.R02330
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02330

namespace NOTTKernel.R02330
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02330

namespace NOTTKernel.R02330
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(4503599627370496, 21, 29992211359285118484481298760849376022133721990098219361037383973192270941755808530090629614647163883435864659519518036366561624486182164599165253937730186866664006008646255158835935663526593198557045191301609051075203574341843877039610444859091380830372565571537433627239069522054529741760522736996986850867059207049992028291702009784050764061956814785562991252394754632102640046498667123430718355162667546987412491844493776249407983052677948356664428246535962176585275897928600248924441726943098829228223529944422684383162632953811581699558585655659372835994576325141164930343805179669075344884794624212449743263292319454650592251220869231086586761714965604548208547218613921583195352081042778340928719930548243673538387997)] 13 343150901970059184522903019792776657115138)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(4503599627370496, 10, 15295729512881565798060763352502026687178883929381058941247263318694949243488004072110966392826290455263336070658783571517869935429029390660247737092013800622546272112700225774413211386193044087530483555186322281800828376655386656253413802284565649534671881610919361219711293359163694898870461467719593594497974730888617195746866566540321501213)] 4 541396629531),(Sparse.frame 127 [(4503599627370496, 21, 29992211359285118484481298760849376022133721990098219361037383973192270941755808530090629614647163883435864659519518036366561624486182164599165253937730186866664006008646255158835935663526593198557045191301609051075203574341843877039610444859091380830372565571537433627239069522054529741760522736996986850867059207049992028291702009784050764061956814785562991252394754632102640046498667123430718355162667546987412491844493776249407983052677948356664428246535962176585275897928600248924441726943098829228223529944422684383162632953811581699558585655659372835994576325141164930343805179669075344884794624212449743263292319454650592251220869231086586761714965604548208547218613921583195352081042778340928719930548243673538387997)] 7 4650561917578731640855)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 116 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 20 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R02330

namespace NOTTKernel.R02330
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R02330

namespace NOTTKernel.R02330
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02330

namespace NOTTKernel.R02330
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02330

namespace NOTTKernel.R02330
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02330

namespace NOTTKernel.R02330
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02330

namespace NOTTKernel.R02330
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB011)))
end NOTTKernel.R02330

namespace NOTTKernel.R02330
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,5,13,79],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02330
