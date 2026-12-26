import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,11,23,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10013852721097,[],[[50000000000000000,7,5,6],[692358498417000000000,5,6,8],[43076415015830000000,32,8,100,997,9970,5],[15391912330000000,1,0],[15391912330000000,1,1],[15391912330000000,1,2],[15391912330000000,1,3],[15391912330000000,1,4],[15391912330000000,1,5],[15391912330000000,1,6],[15391912330000000,1,7],[15391912330000000,1,8]]⟩
def wire : List Int := (([9,7,-41369539086974,24,0,0,0,4321494222680,0,0,1,1,0,4319955031447,0,1,0,1539191233,2,1,0,4319955031447,0,1,0,1539191233,3,2,1,4318415840214,0,2,2,3078382466,1,3078382466,5,2,1,4318415840214,0,1,1,3078382466,7,3,1,4316876648981] ++ [0,2,5,4617573699,3,4617573699,11,3,1,6251985147398,0,1,3,-5800707921552,15,4,1,6250445956165,0,2,11,6156764932,7,-7734277228736,21,3,1,4316876648981,0,1,5,4617573699,23,4,1,4315337457748,0,2,21,6156764932,7,6156764932,31,5,1,6248906764932,0,2]) ++ ([23,-9667846535920,15,7695956165,47,5,1,6156764932,0,1,15,31221445956165,63,6,1,4617573699,0,2,47,9235147398,31,37465735147398,75,4,1,9865728959331,0,1,11,-14454975247732,79,5,1,9864189768098,0,2,75,7695956165,15,-18068719059665,95,6,1,9862650576865,0,2,79,9235147398] ++ ([31,-21682462871598,111,6,1,3619900576865,0,2,79,37465735147398,47,-21682462871598,127,7,1,3618361385632,0,3,111,10774338631,95,43710024338631,63,-25296206683531,151,5,1,4313798266515,0,1,23,7695956165,159,6,1,6247367573699,0,2,151,-11601415843104,31,9235147398,191,7,1,3078382466,0,2] ++ [159,43710024338631,63,10774338631,223,7,1,9861111385632,0,2,159,-25296206683531,95,10774338631,255,8,1,3616822194399,0,3,223,49954313529864,191,-28909950495464,127,12313529864,511,9,1,0,0,1,255,32551399749591])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,151,159,191,223,255,511],24,511,-41369539086974,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4321494222680,0,27157862614983,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,151,159,191,223,255,511]⟩] [⟨1,4319955031447,0,27156323423750,[(0, 1539191233)],[1,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,151,159,191,223,255,511]⟩]) (HAppend.hAppend [⟨2,4319955031447,0,27156323423750,[(0, 1539191233)],[2,3,7,11,15,23,31,47,63,75,79,95,111,127,151,159,191,223,255,511]⟩] (HAppend.hAppend [⟨3,4318415840214,0,27153245041284,[(2, 3078382466),(1, 3078382466)],[3,7,11,15,23,31,47,63,75,79,95,111,127,151,159,191,223,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4318415840214,0,27153245041284,[(1, 3078382466)],[5,7,15,21,23,31,47,63,79,95,111,127,151,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4316876648981,0,27148627467585,[(5, 4617573699),(3, 4617573699)],[7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,6251985147398,0,34889061461253,[(3, -5800707921552)],[11,15,31,47,63,75,79,95,111,127,159,191,223,255,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,6250445956165,0,34882904696321,[(11, 6156764932),(7, -7734277228736)],[15,31,47,63,79,95,111,127,159,191,223,255,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,4316876648981,0,31456268969168,[(5, 4617573699)],[21,23,31,63,95,127,151,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4315337457748,0,31450112204236,[(21, 6156764932),(7, 6156764932)],[23,31,63,95,127,151,159,191,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,6248906764932,0,41117958740156,[(23, -9667846535920),(15, 7695956165)],[31,63,95,127,159,191,223,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨11,6156764932,0,3661458740156,[(15, 31221445956165)],[47,63,111,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,4617573699,0,3652223592758,[(47, 9235147398),(31, 37465735147398)],[63,127,191,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨13,9865728959331,0,70047918721649,[(11, -14454975247732)],[75,79,95,111,127,223,255,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,9864189768098,0,70040222765484,[(75, 7695956165),(15, -18068719059665)],[79,95,111,127,223,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,9862650576865,0,76273737618086,[(79, 9235147398),(31, -21682462871598)],[95,127,223,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,3619900576865,0,32574487618086,[(79, 37465735147398),(47, -21682462871598)],[111,127,255,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,3618361385632,0,32563713279455,[(111, 10774338631),(95, 43710024338631),(63, -25296206683531)],[127,255,511]⟩] (List.replicate 23 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,4313798266515,0,35750057749654,[(23, 7695956165)],[151,159,191,223,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,6247367573699,0,47351473592758,[(151, -11601415843104),(31, 9235147398)],[159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,3078382466,0,3641449254127,[(159, 43710024338631),(63, 10774338631)],[191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨21,9861111385632,0,82505713279455,[(159, -25296206683531),(95, 10774338631)],[223,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨22,3616822194399,0,32551399749591,[(223, 49954313529864),(191, -28909950495464),(127, 12313529864)],[255,511]⟩] (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨23,0,0,0,[(255, 32551399749591)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,151,159,191,223,255]⟩
def initial : Sparse.Cells := [(23, 98, 162542307210284),(22, 98, -3027494868249634),(21, 29, -2081940638608306),(20, 27, -282889229589356),(19, 13, -657360535825907),(18, 4, -165385804873916),(17, 42, -1331288597294788),(16, 12, -386819728985944),(15, 16, -1095901805314592),(14, 7, -455172101595839),(13, 2, -123241209365118),(12, 14, -193909850906486),(11, 5, -85495459063901),(10, 9, -445652183906157),(9, 4, -165416588698576),(8, 1, -41360303939576),(7, 5, -241602688844726),(6, 2, -94331258869654),(5, 3, -124080911818728),(4, 1, -41364921513275),(3, 2, -82729843026550),(2, 1, -41367999895741),(1, 1, -41367999895741),(0, 1, -41369539086974)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,84,[]⟩]
def batchB001 : List Choice := [⟨5,69,[]⟩]
def batchB002 : List Choice := [⟨7,49,[]⟩,⟨11,41,[]⟩]
def batchB004 : List Choice := [⟨15,30,[]⟩,⟨21,9,[]⟩,⟨23,8,[]⟩,⟨31,6,[]⟩,⟨47,13,[]⟩,⟨63,4,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨151,3,[]⟩,⟨159,2,[]⟩,⟨191,1,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB004))⟩
end NOTTKernel.R09196

namespace NOTTKernel.R09196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09196

namespace NOTTKernel.R09196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09196

namespace NOTTKernel.R09196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09196

namespace NOTTKernel.R09196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09196

namespace NOTTKernel.R09196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09196

namespace NOTTKernel.R09196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09196

namespace NOTTKernel.R09196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09196

namespace NOTTKernel.R09196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB004))
end NOTTKernel.R09196

namespace NOTTKernel.R09196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,11,23,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09196
