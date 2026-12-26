import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09653
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,63,47,15],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10014347213316,[],[[261078840337600000,4,4,5],[22476157346330000,7,6,7],[25308074586140000,7,7,8],[26107884033760000000,32,8,100,997,9970,5],[15941348130000000,1,0],[15941348130000000,1,1],[15941348130000000,1,2],[15941348130000000,1,3],[15941348130000000,1,4],[15941348130000000,1,5],[15941348130000000,1,6],[15941348130000000,1,7],[15941348130000000,1,8]]⟩
def wire : List Int := (([9,7,-22986374177837,25,0,0,0,2625135616689,0,0,1,1,0,2623541481876,0,1,0,1594134813,2,1,0,2623541481876,0,1,0,1594134813,3,2,1,2621947347063,0,2,2,3188269626,1,3188269626,5,2,1,2812012742829,0,1,1,-376942521906,7,3,1,2810418608016] ++ [0,2,5,4782404439,3,-565413782859,11,3,1,2620353212250,0,1,3,4782404439,15,4,1,3627922062808,0,2,11,-4030275402232,7,-3270013819168,21,3,1,9564808875,0,1,5,8407343801862,23,4,1,7970674062,0,2,21,6376539252,7,11209791735816,31,5,1,825474128854,0,2]) ++ ([23,-4087517273960,15,14012239669770,47,5,1,6605695826450,0,1,15,-14888868818210,63,6,1,3803247892496,0,2,47,16814687603724,31,-17866642581852,127,7,1,995393132207,0,1,63,19654983322023,175,6,1,5691877773818,0,1,47,5482908315792,191,7,1,2889429839864,0,2,175,19617135537678,63,6396726368424] ++ ([255,8,1,81575079575,0,2,191,22462838082312,127,7310544421056,271,5,1,3546346983233,0,1,15,407875397875,287,6,1,743899049279,0,2,271,16814687603724,31,489450477450,303,6,1,6524120746875,0,2,271,-17866642581852,47,489450477450,319,7,1,3721672812921,0,3,303,19617135537678,287,-20844416345494] ++ [63,571025557025,383,8,1,913818052632,0,2,319,22462838082312,127,652600636600,431,7,1,5610302694243,0,2,303,6396726368424,175,571025557025,447,8,1,2807854760289,0,3,431,22419583471632,319,7310544421056,191,652600636600,511,9,1,0,0,3,447,25270692842601,383,8224362473688,255,734175716175])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,127,175,191,255,271,287,303,319,383,431,447,511],25,511,-22986374177837,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2625135616689,0,13783915557463,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,127,175,191,255,271,287,303,319,383,431,447,511]⟩] [⟨1,2623541481876,0,13782321422650,[(0, 1594134813)],[1,3,5,7,11,15,21,23,31,47,63,127,175,191,255,271,287,303,319,383,431,447,511]⟩]) (HAppend.hAppend [⟨2,2623541481876,0,16393109826025,[(0, 1594134813)],[2,3,7,11,15,23,31,47,63,127,175,191,255,271,287,303,319,383,431,447,511]⟩] (HAppend.hAppend [⟨3,2621947347063,0,16389921556399,[(2, 3188269626),(1, 3188269626)],[3,7,11,15,23,31,47,63,127,175,191,255,271,287,303,319,383,431,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2812012742829,0,14159263944556,[(1, -376942521906)],[5,7,15,21,23,31,47,63,127,175,191,255,271,287,303,319,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2810418608016,0,16955335339258,[(5, 4782404439),(3, -565413782859)],[7,15,23,31,47,63,127,175,191,255,271,287,303,319,383,431,447,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,2620353212250,0,19815025144940,[(3, 4782404439)],[11,15,31,47,63,127,175,191,255,271,287,303,319,383,431,447,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,3627922062808,0,23845300547172,[(11, -4030275402232),(7, -3270013819168)],[15,31,47,63,127,175,191,255,271,287,303,319,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,9564808875,0,5751920142694,[(5, 8407343801862)],[21,23,31,63,127,191,255,287,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,7970674062,0,5745543603442,[(21, 6376539252),(7, 11209791735816)],[23,31,63,127,191,255,287,319,383,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,825474128854,0,9833060877402,[(23, -4087517273960),(15, 14012239669770)],[31,63,127,191,255,287,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,6605695826450,0,44514391062978,[(15, -14888868818210)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,3803247892496,0,27699703459254,[(47, 16814687603724),(31, -17866642581852)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 63 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,995393132207,0,8044720137231,[(63, 19654983322023)],[127,255,383,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨14,5691877773818,0,42814149336165,[(47, 5482908315792)],[175,191,255,431,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,2889429839864,0,23197013798487,[(175, 19617135537678),(63, 6396726368424)],[191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨16,81575079575,0,734175716175,[(191, 22462838082312),(127, 7310544421056)],[255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨17,3546346983233,0,26657471814230,[(15, 407875397875)],[271,287,303,319,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,743899049279,0,9842784210506,[(271, 16814687603724),(31, 489450477450)],[287,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,6524120746875,0,50304336093678,[(271, -17866642581852),(47, 489450477450)],[303,319,383,431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,3721672812921,0,30687200556000,[(303, 19617135537678),(287, -20844416345494),(63, 571025557025)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,913818052632,0,8224362473688,[(319, 22462838082312),(127, 652600636600)],[383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨22,5610302694243,0,47690276314233,[(303, 6396726368424),(175, 571025557025)],[431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨23,2807854760289,0,25270692842601,[(431, 22419583471632),(319, 7310544421056),(191, 652600636600)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨24,0,0,0,[(447, 25270692842601),(383, 8224362473688),(255, 734175716175)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,127,175,191,255,271,287,303,319,383,431,447]⟩
def initial : Sparse.Cells := [(24, 157, 420576335691886),(23, 72, -1436642289144569),(22, 15, -542323825485083),(21, 52, -389253175342261),(20, 38, -1109367734999596),(19, 10, -427841252169467),(18, 14, -176090904277100),(17, 5, -132235785283516),(16, 33, -24912731754107),(15, 19, -411444580829898),(14, 5, -181304964784981),(13, 14, -142609696382921),(12, 14, -417779462891243),(11, 5, -208719506363941),(10, 9, -132333611309254),(9, 4, -51769578289373),(8, 1, -14954378763068),(7, 5, -134275162272891),(6, 2, -45953618737918),(5, 3, -70450951273005),(4, 1, -23361722564930),(3, 2, -45963183546796),(2, 1, -22984780043024),(1, 1, -22984780043024),(0, 1, -22986374177837)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,16,[]⟩,⟨5,37,[]⟩,⟨7,13,[]⟩,⟨11,5,[]⟩,⟨15,4,[]⟩]
def batchB005 : List Choice := [⟨21,34,[32]⟩,⟨23,16,[14]⟩,⟨31,6,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,5,[2,3,4]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨271,2,[]⟩,⟨287,1,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R09653

namespace NOTTKernel.R09653
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09653

namespace NOTTKernel.R09653
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09653

namespace NOTTKernel.R09653
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09653

namespace NOTTKernel.R09653
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09653

namespace NOTTKernel.R09653
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09653

namespace NOTTKernel.R09653
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R09653

namespace NOTTKernel.R09653
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,63,47,15],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09653
