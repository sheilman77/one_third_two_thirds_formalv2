import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02932
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,7,19],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000561309462,[],[[63143053349600000,0,1,2],[373920018137500000,0,2,3],[509457123562100000,0,3,4],[17679277166000000,0,5,6],[37009087810000000,1,5],[3544647431990000000,1,6],[801870660000000,1,0],[801870660000000,1,1],[801870660000000,1,2],[801870660000000,1,3],[801870660000000,1,4]]⟩
def wire : List Int := (([7,2,-6209845668594,24,0,0,0,358566587310,0,0,1,1,0,358486400244,0,1,0,80187066,2,1,1,358486400244,0,1,0,80187066,3,2,1,358406213178,0,2,2,160374132,1,160374132,5,2,1,358406213178,0,1,1,631590907628,7,3,1,358326026112] ++ [0,2,5,240561198,3,240561198,9,2,1,358406213178,0,1,1,3739360555507,11,3,1,358326026112,0,2,9,240561198,3,3739440742573,13,3,1,358326026112,0,2,9,631671094694,5,240561198,15,4,1,358245839046,0,3,13,320748264,11,320748264,7,320748264,19,3]) ++ ([1,358326026112,0,1,3,5094811796819,23,4,1,358245839046,0,2,19,320748264,7,5094891983885,27,4,1,358245839046,0,2,19,3739520929639,11,320748264,31,5,1,358165651980,0,3,27,400935330,23,400935330,15,400935330,39,4,1,354625117331,0,1,7,14803635124,47,5] ++ ([1,354544930265,0,2,39,400935330,15,18504543905,55,5,1,354544930265,0,2,39,5094972170951,23,18504543905,63,6,1,354464743199,0,3,55,481122396,47,481122396,31,22205452686,83,4,1,3861282913,0,1,19,1594651744456,87,5,1,3781095847,0,2,83,400935330,23,1949116487655] ++ [91,5,1,3781095847,0,2,83,3739601116705,27,1949116487655,95,6,1,3700908781,0,3,91,481122396,87,481122396,31,2303581230854,119,6,1,80187066,0,2,87,22205452686,55,2126788459194,127,7,1,0,0,3,119,561309462,95,25906361467,63,2481253202393])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,83,87,91,95,119,127],24,127,-6209845668594,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,358566587310,0,2330690398311,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,83,87,91,95,119,127]⟩] [⟨1,358486400244,0,2330610211245,[(0, 80187066)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,83,87,91,95,119,127]⟩]) (HAppend.hAppend [⟨2,358486400244,0,2330610211245,[(0, 80187066)],[2,3,7,11,15,19,23,27,31,39,47,55,63,83,87,91,95,119,127]⟩] (HAppend.hAppend [⟨3,358406213178,0,2330449837113,[(2, 160374132),(1, 160374132)],[3,7,11,15,19,23,27,31,39,47,55,63,83,87,91,95,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,358406213178,0,2330449837113,[(1, 631590907628)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,358326026112,0,2330209275915,[(5, 240561198),(3, 240561198)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,358406213178,0,1976065280980,[(1, 3739360555507)],[9,11,13,15,27,31,47,63,91,95,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,358326026112,0,1975824719782,[(9, 240561198),(3, 3739440742573)],[11,15,27,31,47,63,91,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,358326026112,0,2330209275915,[(9, 631671094694),(5, 240561198)],[13,15,31,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,358245839046,0,2329888527651,[(13, 320748264),(11, 320748264),(7, 320748264)],[15,31,47,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨10,358326026112,0,1617819441934,[(3, 5094811796819)],[19,23,27,31,55,63,83,87,91,95,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨11,358245839046,0,1971883249803,[(19, 320748264),(7, 5094891983885)],[23,31,55,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,358245839046,0,1975503971518,[(19, 3739520929639),(11, 320748264)],[27,31,63,91,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,358165651980,0,2329487592321,[(27, 400935330),(23, 400935330),(15, 400935330)],[31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,354625117331,0,2482135260119,[(7, 14803635124)],[39,47,55,63,119,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,354544930265,0,2481734324789,[(39, 400935330),(15, 18504543905)],[47,63,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,354544930265,0,2127349768656,[(39, 5094972170951),(23, 18504543905)],[55,63,119,127]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,354464743199,0,2481253202393,[(55, 481122396),(47, 481122396),(31, 22205452686)],[63,127]⟩] (List.replicate 19 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,3861282913,0,23167697478,[(19, 1594651744456)],[83,87,91,95,119,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨19,3781095847,0,22766762148,[(83, 400935330),(23, 1949116487655)],[87,95,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨20,3781095847,0,26387483863,[(83, 3739601116705),(27, 1949116487655)],[91,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨21,3700908781,0,25906361467,[(91, 481122396),(87, 481122396),(31, 2303581230854)],[95,127]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨22,80187066,0,561309462,[(87, 22205452686),(55, 2126788459194)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,0,0,0,[(119, 561309462),(95, 25906361467),(63, 2481253202393)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,83,87,91,95,119]⟩
def initial : Sparse.Cells := [(23, 84, 33762478794549),(22, 15, 15419169495561),(21, 32, 23345743584264),(20, 7, 16024425927890),(19, 7, 5765168898624),(18, 2, 959716867758),(17, 37, -97646225982691),(16, 8, -7515745245417),(15, 11, -50624271099980),(14, 3, -17952252199726),(13, 18, -39915049111166),(12, 5, -2160075611553),(11, 5, -4940932278069),(10, 2, -2229586621154),(9, 8, -32821258057484),(8, 2, -7416667844029),(7, 3, -7410493094469),(6, 1, -2470404926021),(5, 3, -17996663105098),(4, 1, -5578174573900),(3, 2, -12419210214792),(2, 1, -6209765481528),(1, 1, -6209765481528),(0, 1, -6209845668594)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,66,[]⟩]
def batchB001 : List Choice := [⟨3,33,[]⟩]
def batchB002 : List Choice := [⟨5,79,[23,24,25,30,31,32,34,38,39,44,45,53,57,58,64,73,74]⟩]
def batchB003 : List Choice := [⟨7,20,[6,16]⟩,⟨9,8,[]⟩,⟨11,6,[]⟩,⟨13,16,[1,7,13]⟩,⟨15,10,[1,7]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨39,8,[4]⟩,⟨47,6,[1,2]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨83,0,[]⟩,⟨87,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB003))⟩
end NOTTKernel.R02932

namespace NOTTKernel.R02932
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02932

namespace NOTTKernel.R02932
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02932

namespace NOTTKernel.R02932
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02932

namespace NOTTKernel.R02932
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02932

namespace NOTTKernel.R02932
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02932

namespace NOTTKernel.R02932
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02932

namespace NOTTKernel.R02932
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02932

namespace NOTTKernel.R02932
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB003))
end NOTTKernel.R02932

namespace NOTTKernel.R02932
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,7,19],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02932
