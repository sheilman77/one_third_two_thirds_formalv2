import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00711
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,15,2],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10018531401245,[],[[35190564329060000,7,2,3],[56168164214900000,4,4,5],[1142320662401000000000,5,3,5],[23509220038830000,7,5,6],[121300962933050000000,25,6,20,157],[26473430350000000,1,0],[26473430350000000,1,1],[26473430350000000,1,2],[26473430350000000,1,3],[26473430350000000,1,4],[26473430350000000,1,5],[26473430350000000,1,6]]⟩
def wire : List Int := (([7,4,-16969558194333,27,0,0,0,2444550659902,0,0,1,1,1,4458885455667,0,1,0,-2014334795765,2,1,1,3026224980933,0,1,0,-581674321031,3,2,1,5081450200247,0,2,2,-4110450438628,1,-1245129489160,5,2,1,62520203328,0,1,1,8792730504678,7,3,1,685084947908] ++ ([0,2,5,-1867694233740,3,13189095757017,9,2,1,5690653220736,0,1,1,-2463535530138,11,3,1,6313217965316,0,2,9,-1867694233740,3,-3695303295207,13,3,1,1294287968397,0,2,9,13189095757017,5,-3695303295207,15,4,1,1957743136526,0,3,13,-2653820672516,11,17421899315160,7,-5090632754472,19,3] ++ [1,4476230791515,0,1,3,1815658226196,23,4,1,79865539176,0,2,19,17585461009356,7,2420877634928,27,4,1,5707998556584,0,2,19,-4927071060276,11,2420877634928,31,5,1,1352523727794,0,3,27,21777374143950,23,-6363290943090,15,3026097043660,47,5,1,682964006545,0,1,15,6373895649905,63,6])) ++ ([1,77744597813,0,2,47,3631316452392,31,7648674779886,66,2,1,2948480383120,0,1,2,155489195626,67,3,1,5003705602434,0,2,66,-6165675657942,3,233233793439,71,4,1,607340350095,0,2,67,17585461009356,7,310978391252,75,4,1,6235473367503,0,2,67,-4927071060276,11,310978391252,79,5] ++ ([1,1879998538713,0,3,75,21777374143950,71,-6363290943090,15,388722989065,83,4,1,4398486193702,0,2,67,2420877634928,19,310978391252,87,5,1,2120941363,0,3,83,21981826261695,71,3026097043660,23,388722989065,91,5,1,5630253958771,0,3,83,-6158838825345,75,3026097043660,27,388722989065,95,6,1,1274779129981] ++ [0,4,91,26132848972740,87,-7635949131708,79,3631316452392,31,466467586878,111,6,1,605219408732,0,2,79,7648674779886,47,466467586878,127,7,1,0,0,3,111,4236535861124,95,8923453909867,63,544212184691])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,47,63,66,67,71,75,79,83,87,91,95,111,127],27,127,-16969558194333,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2444550659902,0,9007806877325,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,47,63,66,67,71,75,79,83,87,91,95,111,127]⟩] (HAppend.hAppend [⟨1,4458885455667,0,11022141673090,[(0, -2014334795765)],[1,3,5,7,9,11,13,15,19,23,27,31,47,63,67,71,75,79,83,87,91,95,111,127]⟩] [⟨2,3026224980933,0,13175750720541,[(0, -581674321031)],[2,3,7,11,15,19,23,27,31,47,63,66,67,71,75,79,83,87,91,95,111,127]⟩])) (HAppend.hAppend [⟨3,5081450200247,0,17286201159169,[(2, -4110450438628),(1, -1245129489160)],[3,7,11,15,19,23,27,31,47,63,67,71,75,79,83,87,91,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,62520203328,0,2229411168412,[(1, 8792730504678)],[5,7,13,15,23,31,47,63,71,79,87,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,685084947908,0,4097105402152,[(5, -1867694233740),(3, 13189095757017)],[7,15,23,31,47,63,71,79,87,95,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,5690653220736,0,21084699371489,[(1, -2463535530138)],[9,11,13,15,27,31,47,63,75,79,91,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,6313217965316,0,27971323602148,[(9, -1867694233740),(3, -3695303295207)],[11,15,27,31,47,63,75,79,91,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1294287968397,0,7895603614472,[(9, 13189095757017),(5, -3695303295207)],[13,15,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,1957743136526,0,10549424286988,[(13, -2653820672516),(11, 17421899315160),(7, -5090632754472)],[15,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,4476230791515,0,19261688776580,[(3, 1815658226196)],[19,23,27,31,63,83,87,91,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨11,79865539176,0,1676227767224,[(19, 17585461009356),(7, 2420877634928)],[23,31,63,87,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,5707998556584,0,29970261108527,[(19, -4927071060276),(11, 2420877634928)],[27,31,63,91,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,1352523727794,0,8192886964577,[(27, 21777374143950),(23, -6363290943090),(15, 3026097043660)],[31,63,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,682964006545,0,4175528637083,[(15, 6373895649905)],[47,63,111,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨15,77744597813,0,544212184691,[(47, 3631316452392),(31, 7648674779886)],[63,127]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨16,2948480383120,0,15733387173233,[(2, 155489195626)],[66,67,71,75,79,83,87,91,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨17,5003705602434,0,21899062831175,[(66, -6165675657942),(3, 233233793439)],[67,71,75,79,83,87,91,95,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,607340350095,0,4313601821819,[(67, 17585461009356),(7, 310978391252)],[71,79,87,95,111,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,6235473367503,0,33662584784960,[(67, -4927071060276),(11, 310978391252)],[75,79,91,95,111,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,1879998538713,0,11885210641010,[(75, 21777374143950),(71, -6363290943090),(15, 388722989065)],[79,95,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,4398486193702,0,23269331039854,[(67, 2420877634928),(19, 310978391252)],[83,87,91,95,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨22,2120941363,0,1287504778159,[(83, 21981826261695),(71, 3026097043660),(23, 388722989065)],[87,95,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,5630253958771,0,35056302882607,[(83, -6158838825345),(75, 3026097043660),(27, 388722989065)],[91,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨24,1274779129981,0,8923453909867,[(91, 26132848972740),(87, -7635949131708),(79, 3631316452392),(31, 466467586878)],[95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,605219408732,0,4236535861124,[(79, 7648674779886),(47, 466467586878)],[111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,0,0,0,[(111, 4236535861124),(95, 8923453909867),(63, 544212184691)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,19,23,27,31,47,63,66,67,71,75,79,83,87,91,95,111]⟩
def initial : Sparse.Cells := [(26, 124, 356956528969092),(25, 28, -68260285505364),(24, 70, -333097086423912),(23, 16, -370932155620092),(22, 16, -27616041558204),(21, 5, -95360456117622),(20, 20, -185330241374518),(19, 6, -151430369608764),(18, 6, -38867709260604),(17, 3, -64985656824052),(16, 1, -17395743319738),(15, 26, 899606294240),(14, 8, -39635280423590),(13, 18, -126191790939254),(12, 5, -113447332974266),(11, 5, -23397204695738),(10, 2, -38259388980858),(9, 8, -90626445622830),(8, 2, -22144798543846),(7, 3, -72596434777640),(6, 1, -21447428520236),(5, 3, -27571370638376),(4, 1, -10191162485420),(3, 2, -41890705433250),(2, 1, -17551232515364),(1, 1, -18983892990098),(0, 1, -16969558194333)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,38,[]⟩,⟨2,11,[]⟩,⟨3,10,[]⟩]
def batchB003 : List Choice := [⟨5,86,[1]⟩]
def batchB004 : List Choice := [⟨7,22,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨19,4,[]⟩,⟨23,4,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨66,0,[]⟩,⟨67,0,[]⟩,⟨71,4,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨83,0,[]⟩,⟨87,1,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB004))⟩
end NOTTKernel.R00711

namespace NOTTKernel.R00711
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00711

namespace NOTTKernel.R00711
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00711

namespace NOTTKernel.R00711
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00711

namespace NOTTKernel.R00711
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00711

namespace NOTTKernel.R00711
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00711

namespace NOTTKernel.R00711
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00711

namespace NOTTKernel.R00711
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB004))
end NOTTKernel.R00711

namespace NOTTKernel.R00711
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,15,2],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00711
