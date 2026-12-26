import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01378
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,7,119],5)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10029841394376,[],[[20956464148970000,7,4,5],[37170313743360000,7,5,6],[18622458614650000000,1,7],[1858515687168000000000,5,6,7],[470290836431000,13,3,5,6],[37301742970000000,1,0],[37301742970000000,1,1],[37301742970000000,1,2],[37301742970000000,1,3],[37301742970000000,1,4],[37301742970000000,1,5],[37301742970000000,1,6]]⟩
def wire : List Int := (([8,5,-14992324932089,26,0,0,0,1888357081542,0,0,1,1,0,1884626907245,0,1,0,3730174297,2,1,0,1884626907245,0,1,0,3730174297,3,2,0,1880896732948,0,2,2,7460348594,1,7460348594,5,2,1,1880896732948,0,1,1,7460348594,7,3,1,5180423310334] ++ ([0,2,5,-9898579732158,3,-9898579732158,9,2,1,1410605896517,0,1,1,948042021456,11,3,1,1406875722220,0,2,9,11190522891,3,1422063032184,13,3,1,1406875722220,0,2,9,11190522891,5,1422063032184,15,4,1,4706402299606,0,3,13,-13198106309544,11,-13198106309544,7,1896084042912,23,4] ++ [1,2560173804718,0,1,7,10480998022464,31,5,1,2086152793990,0,2,23,2370105053640,15,13101247528080,39,4,1,3101730864938,0,1,7,8314769781584,47,5,1,2627709854210,0,2,39,2370105053640,15,10393462226980,55,5,1,481481359322,0,2,39,13101247528080,23,10393462226980,63,6,1,7460348594])) ++ ([0,3,55,2844126064368,47,15721497033696,31,12472154672376,71,4,1,5176693136037,0,1,7,14920697188,79,5,1,4702672125309,0,2,71,2370105053640,15,18650871485,87,5,1,2556443630421,0,2,71,13101247528080,23,18650871485,95,6,1,2082422619693,0,3,87,2844126064368,79,15721497033696,31,22381045782] ++ ([103,5,1,3098000690641,0,2,71,10393462226980,39,18650871485,111,6,1,2623979679913,0,3,103,2844126064368,79,12472154672376,47,22381045782,119,6,1,477751185025,0,3,103,15721497033696,87,12472154672376,55,22381045782,127,7,1,3730174297,0,4,119,3318147075096,111,18341746539312,95,14550847117772,63,26111220079] ++ [247,7,1,474021010728,0,1,119,26111220079,255,8,1,0,0,2,247,3792168085824,127,29841394376])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,247,255],26,255,-14992324932089,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1888357081542,0,13394211224011,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩] (HAppend.hAppend [⟨1,1884626907245,0,13390481049714,[(0, 3730174297)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩] [⟨2,1884626907245,0,13860771886145,[(0, 3730174297)],[2,3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩])) (HAppend.hAppend [⟨3,1880896732948,0,13853311537551,[(2, 7460348594),(1, 7460348594)],[3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1880896732948,0,13853311537551,[(1, 7460348594)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5180423310334,0,23774538928267,[(5, -9898579732158),(3, -9898579732158)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,1410605896517,0,12442439028258,[(1, 948042021456)],[9,11,13,15,31,47,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1406875722220,0,12431248505367,[(9, 11190522891),(3, 1422063032184)],[11,15,31,47,63,79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1406875722220,0,12431248505367,[(9, 11190522891),(5, 1422063032184)],[13,15,31,47,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,4706402299606,0,25629354814911,[(13, -13198106309544),(11, -13198106309544),(7, 1896084042912)],[15,31,47,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2560173804718,0,13293540905803,[(7, 10480998022464)],[23,31,55,63,87,95,119,127,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,2086152793990,0,12528107286831,[(23, 2370105053640),(15, 13101247528080)],[31,63,95,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨12,3101730864938,0,16001326206903,[(7, 8314769781584)],[39,47,55,63,103,111,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,2627709854210,0,15777449648151,[(39, 2370105053640),(15, 10393462226980)],[47,63,111,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,481481359322,0,2900078678823,[(39, 13101247528080),(23, 10393462226980)],[55,63,119,127,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,7460348594,0,55952614455,[(55, 2844126064368),(47, 15721497033696),(31, 12472154672376)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,5176693136037,0,28921390669928,[(7, 14920697188)],[71,79,87,95,103,111,119,127,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,4702672125309,0,30302185545844,[(71, 2370105053640),(15, 18650871485)],[79,95,111,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨18,2556443630421,0,15820143141848,[(71, 13101247528080),(23, 18650871485)],[87,95,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,2082422619693,0,14580688512148,[(87, 2844126064368),(79, 15721497033696),(31, 22381045782)],[95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,3098000690641,0,19069485503168,[(71, 10393462226980),(39, 18650871485)],[103,111,119,127,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,2623979679913,0,18371587933688,[(103, 2844126064368),(79, 12472154672376),(47, 22381045782)],[111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,477751185025,0,3347988469472,[(103, 15721497033696),(87, 12472154672376),(55, 22381045782)],[119,127,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,3730174297,0,29841394376,[(119, 3318147075096),(111, 18341746539312),(95, 14550847117772),(63, 26111220079)],[127,255]⟩] (List.replicate 119 (default : Site)))) (HAppend.hAppend [⟨24,474021010728,0,3792168085824,[(119, 26111220079)],[247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,0,0,0,[(247, 3792168085824),(127, 29841394376)],[255]⟩]))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,247]⟩
def initial : Sparse.Cells := [(25, 120, 343931712080736),(24, 18, -24124361305176),(23, 102, 296753225614728),(22, 18, -24594363266598),(21, 28, -372674623934707),(20, 6, -93052874116425),(19, 28, -294148850202807),(18, 6, -78430833490485),(17, 11, -271012218600688),(16, 3, -74594380332504),(15, 28, 6720679106548),(14, 6, -22406852170812),(13, 11, -163114180503540),(12, 3, -49694833079316),(11, 11, -134953213372100),(10, 3, -43196148356676),(9, 8, -203677360400984),(8, 2, -27588433590459),(7, 3, -41147504967473),(6, 1, -14040552736336),(5, 3, -74639142424068),(4, 1, -14981134409198),(3, 2, -29962268818396),(2, 1, -14988594757792),(1, 1, -14988594757792),(0, 1, -14992324932089)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R01378

namespace NOTTKernel.R01378
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01378

namespace NOTTKernel.R01378
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01378

namespace NOTTKernel.R01378
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01378

namespace NOTTKernel.R01378
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01378

namespace NOTTKernel.R01378
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R01378

namespace NOTTKernel.R01378
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,7,119],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01378
