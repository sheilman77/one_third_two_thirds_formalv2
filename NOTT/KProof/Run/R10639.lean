import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10639
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,47,47],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10017839020437,[],[[410381635496700000,0,4,5],[19250553135880000,7,4,5],[11853837243030000,7,7,8],[344275717421200000,32,6,2500,19701,9245,3],[9625276567940000000,32,8,200,1849,9245,3],[19821133820000000,1,0],[19821133820000000,1,1],[19821133820000000,1,2],[19821133820000000,1,3],[19821133820000000,1,4],[19821133820000000,1,5],[19821133820000000,1,6],[19821133820000000,1,7],[19821133820000000,1,8]]⟩
def wire : List Int := (([9,7,-25026369215219,21,0,0,0,2803583627577,0,0,1,1,0,2801601514195,0,1,0,1982113382,2,1,0,2801601514195,0,1,0,1982113382,3,2,1,2799619400813,0,2,2,3964226764,1,3964226764,5,2,1,2799619400813,0,1,1,3964226764,7,3,1,2797637287431] ++ [0,2,5,5946340146,3,5946340146,15,4,1,3274127672242,0,1,7,-1905961539244,31,5,1,868617747080,0,1,15,12027549625810,47,5,1,5491827997124,0,1,15,-6984685269443,63,6,1,3086318071962,0,2,47,14433059550972,31,-13306201949292,95,6,1,5946340145,0,1,31,5176028441610]) ++ ([127,7,1,2223646665027,0,2,95,-15523902274174,63,6038699848545,175,6,1,4009835034764,0,1,47,8891957774160,191,7,1,1604325109602,0,2,175,16838569476134,63,10373950736520,255,8,1,741653702667,0,2,191,6901371255480,127,11855943698880,303,6,1,4750174294457,0,1,47,4449922216002,319,7] ++ ([1,2344664369295,0,2,303,16838569476134,63,5191575918669,383,8,1,1481992962360,0,2,319,6901371255480,127,5933229621336,431,7,1,3268181332097,0,2,303,10373950736520,175,5191575918669,447,8,1,862671406935,0,3,431,19244079401296,319,11855943698880,191,5933229621336,511,9,1,0,0,3,447,7764042662415] ++ [383,13337936661240,255,6674883324003])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,175,191,255,303,319,383,431,447,511],21,511,-25026369215219,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2803583627577,0,18316433957177,[],[0,1,2,3,5,7,15,31,47,63,95,127,175,191,255,303,319,383,431,447,511]⟩] [⟨1,2801601514195,0,18314451843795,[(0, 1982113382)],[1,3,5,7,15,31,47,63,95,127,175,191,255,303,319,383,431,447,511]⟩]) (HAppend.hAppend [⟨2,2801601514195,0,18314451843795,[(0, 1982113382)],[2,3,7,15,31,47,63,95,127,175,191,255,303,319,383,431,447,511]⟩] [⟨3,2799619400813,0,18310487617031,[(2, 3964226764),(1, 3964226764)],[3,7,15,31,47,63,95,127,175,191,255,303,319,383,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2799619400813,0,18310487617031,[(1, 3964226764)],[5,7,15,31,47,63,95,127,175,191,255,303,319,383,431,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2797637287431,0,18304541276885,[(5, 5946340146),(3, 5946340146)],[7,15,31,47,63,95,127,175,191,255,303,319,383,431,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,3274127672242,0,20210502816129,[(7, -1905961539244)],[15,31,47,63,95,127,175,191,255,303,319,383,431,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,868617747080,0,8182953190319,[(15, 12027549625810)],[31,63,95,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,5491827997124,0,38383264866975,[(15, -6984685269443)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,3086318071962,0,23950205316003,[(47, 14433059550972),(31, -13306201949292)],[63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨10,5946340145,0,3006924748709,[(31, 5176028441610)],[95,127,255,383,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,2223646665027,0,18530827022883,[(95, -15523902274174),(63, 6038699848545)],[127,255,383,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨12,4009835034764,0,30414824055617,[(47, 8891957774160)],[175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,1604325109602,0,13576254579483,[(175, 16838569476134),(63, 10373950736520)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨14,741653702667,0,6674883324003,[(191, 6901371255480),(127, 11855943698880)],[255,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨15,4750174294457,0,36458555837429,[(47, 4449922216002)],[303,319,383,431,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,2344664369295,0,19619986361295,[(303, 16838569476134),(63, 5191575918669)],[319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨17,1481992962360,0,13337936661240,[(319, 6901371255480),(127, 5933229621336)],[383,511]⟩] (List.replicate 47 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,3268181332097,0,27008122063711,[(303, 10373950736520),(175, 5191575918669)],[431,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,862671406935,0,7764042662415,[(431, 19244079401296),(319, 11855943698880),(191, 5933229621336)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨20,0,0,0,[(447, 7764042662415),(383, 13337936661240),(255, 6674883324003)],[511]⟩]))))))).toArray,[3,5,7,15,31,47,63,95,127,175,191,255,303,319,383,431,447]⟩
def initial : Sparse.Cells := [(20, 60, 114731544742167),(19, 24, -96148932280941),(18, 6, -116708520125631),(17, 18, -216706044444351),(16, 9, -149713902013305),(15, 3, -88365603382836),(14, 18, -118981262164875),(13, 9, -105293546431725),(12, 3, -75039496708362),(11, 9, -182503550322390),(10, 3, -29150580020253),(9, 6, -143013462570885),(8, 3, -101715370030842),(7, 3, -44678665345083),(6, 3, -80761314222513),(5, 3, -75043429604781),(4, 1, -25020422875073),(3, 2, -50040845750146),(2, 1, -25024387101837),(1, 1, -25024387101837),(0, 1, -25026369215219)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,19,[]⟩,⟨5,19,[]⟩,⟨7,13,[]⟩,⟨15,8,[]⟩,⟨31,6,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,3,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10639

namespace NOTTKernel.R10639
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10639

namespace NOTTKernel.R10639
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10639

namespace NOTTKernel.R10639
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10639

namespace NOTTKernel.R10639
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10639

namespace NOTTKernel.R10639
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10639

namespace NOTTKernel.R10639
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,47,47],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10639
