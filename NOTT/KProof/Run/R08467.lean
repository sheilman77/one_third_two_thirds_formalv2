import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08467
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,7,11,39],7)
def packet : Insertion.Rows.Replay.Packet := ⟨2162160000000000,21627646541551290240,[1,1,1,2,1,3,2,5,1,4,9,3,8,7,24,2,7,16,15,55,3,11,10,45,26,126],([[688012453674209664000000,0,3,4],[741108320594073432000000,0,4,5],[49092819019780536000000,0,5,6],[205097754881571552000000,15],[1694062835448984000000,4,4,5],[6703466100116385600000000,1,7],[7558176939112800000000,1,0],[7558176939112800000000,1,1],[7558176939112800000000,1,2],[7558176939112800000000,1,3],[7558176939112800000000,1,4],[7558176939112800000000,1,5],[7558176939112800000000,1,6],[1,33,5,0,6152932646447146560000000000],[1,34,5,1,6152932646447146560000000000],[1,33,7,0,6152932646447146560000000000],[1,34,7,1,2050977548815715520000000000],[1,33,15,0,6152932646447146560000000000],[1,34,15,1,1230586529289429312000000000],[1,33,21,0,6152932646447146560000000000],[1,34,21,1,6152932646447146560000000000],[1,33,23,0,12305865292894293120000000000],[1,34,23,1,3076466323223573280000000000],[1,33,31,0,18458797939341439680000000000],[1,34,31,1,2050977548815715520000000000],[1,33,39,0,6152932646447146560000000000],[1,34,39,1,2050977548815715520000000000],[1,33,47,0,12305865292894293120000000000],[1,34,47,1,1538233161611786640000000000],[1,33,55,0,18458797939341439680000000000],[1,34,55,1,2636971134191634240000000000],[1,33,63,0,49223461171577172480000000000],[1,34,63,1,2050977548815715520000000000],[1,33,79,0,6152932646447146560000000000],[1,34,79,1,878990378063878080000000000],[1,33,95,0,24611730585788586240000000000],[1,34,95,1,1538233161611786640000000000],[1,33,111,0,18458797939341439680000000000],[1,34,111,1,1230586529289429312000000000],[1,33,127,0,92293989696707198400000000000],[1,34,127,1,1678072539940130880000000000],[1,33,167,0,6152932646447146560000000000],[1,34,167,1,2050977548815715520000000000],[1,33,175,0,18458797939341439680000000000],[1,34,175,1,1678072539940130880000000000],[1,33,183,0,24611730585788586240000000000],[1,34,183,1,2461173058578858624000000000],[1,33,191,0,92293989696707198400000000000]] ++ [[1,34,191,1,2050977548815715520000000000],[1,33,239,0,36917595878682879360000000000],[1,34,239,1,1419907533795495360000000000],[1,33,255,0,221505575272097276160000000000],[1,34,255,1,1757980756127756160000000000]])⟩
def wire : List Int := (([8,7,-4246932569024,26,0,0,0,312482579395,0,0,1,1,0,312133013362,0,1,0,349566033,2,1,0,312133013362,0,1,0,349566033,3,2,1,311783447329,0,2,2,699132066,1,699132066,5,2,1,312353838857,-2845734194716,1,1,-441650990,7,3,1,312574664352] ++ ([-948578064906,2,5,-662476485,3,-2373651069,11,3,1,311433881296,0,1,3,1048698099,15,4,1,312225098319,-569146838944,2,11,-3164868092,7,1398264132,21,3,1,303598832848,-2845734194716,1,5,3208325798331,23,4,1,303819658343,-1422867097358,2,21,-883301980,7,3217080804340,31,5,1,303470092310,-948578064906,2] ++ [23,1747830165,15,43775030045,39,4,1,319489755241,-948578064906,1,7,3399969046821,47,5,1,319140189208,-711433548679,2,39,1747830165,15,3393053955932,55,5,1,310734749232,-1219600369164,2,39,3225835810349,23,-34575454445,63,6,1,310385183199,-948578064906,3,55,2097396198,47,52530036054,31,-41490545334,75,4,1,311084315263])) ++ ([0,1,11,228452779153,79,5,1,311875532286,-406533456388,2,75,-3956085115,15,228802345186,95,6,1,303120526277,-711433548679,2,79,52530036054,31,229151911219,111,6,1,318790623175,-569146838944,2,79,3386138865043,47,2097396198,127,7,1,310035617166,-776109325832,3,111,61285042063,95,-48405636223,63,2446962231,167,5] ++ ([1,9454138075,-948578064906,1,39,1550178085830,175,6,1,9104572042,-776109325832,2,167,2097396198,47,1860213702996,183,6,1,699132066,-1138293677887,2,167,3234590816358,55,1860213702996,191,7,1,349566033,-948578064906,3,183,2446962231,175,61285042063,63,2170249320162,239,7,1,8755006009,-656707891089,2,175,2446962231,111,2170249320162] ++ [255,8,1,0,-813066912776,3,239,70040048072,191,2796528264,127,2480284937328])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,75,79,95,111,127,167,175,183,191,239,255],26,255,-4246932569024,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,312482579395,0,2174262861243,[],[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,75,79,95,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend [⟨1,312133013362,0,2173913295210,[(0, 349566033)],[1,3,5,7,11,15,21,23,31,39,47,55,63,75,79,95,111,127,167,175,183,191,239,255]⟩] [⟨2,312133013362,0,2173913295210,[(0, 349566033)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,167,175,183,191,239,255]⟩])) (HAppend.hAppend [⟨3,311783447329,0,2173214163144,[(2, 699132066),(1, 699132066)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,312353838857,-2845734194716,2176066120784,[(1, -441650990)],[5,7,15,21,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,312574664352,-948578064906,2176728597269,[(5, -662476485),(3, -2373651069)],[7,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,311433881296,0,2172165465045,[(3, 1048698099)],[11,15,31,47,63,75,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,312225098319,-569146838944,2175330333137,[(11, -3164868092),(7, 1398264132)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,303598832848,-2845734194716,1829998437066,[(5, 3208325798331)],[21,23,31,55,63,95,127,183,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,303819658343,-1422867097358,1830881739046,[(21, -883301980),(7, 3217080804340)],[23,31,55,63,95,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,303470092310,-948578064906,2131555303092,[(23, 1747830165),(15, 43775030045)],[31,63,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,319489755241,-948578064906,1616357052355,[(7, 3399969046821)],[39,47,55,63,111,127,167,175,183,191,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨12,319140189208,-711433548679,1924295273323,[(39, 1747830165),(15, 3393053955932)],[47,63,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,310734749232,-1219600369164,1865457193491,[(39, 3225835810349),(23, -34575454445)],[55,63,127,183,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,310385183199,-948578064906,2173045848426,[(55, 2097396198),(47, 52530036054),(31, -41490545334)],[63,127,191,255]⟩] (List.replicate 11 (default : Site)))) (HAppend.hAppend [⟨15,311084315263,0,2480453252044,[(11, 228452779153)],[75,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,311875532286,-406533456388,2484409337159,[(75, -3956085115),(15, 228802345186)],[79,95,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,303120526277,-711433548679,2431879301105,[(79, 52530036054),(31, 229151911219)],[95,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨18,318790623175,-569146838944,2240289368234,[(79, 3386138865043),(47, 2097396198)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,310035617166,-776109325832,2480284937328,[(111, 61285042063),(95, -48405636223),(63, 2446962231)],[127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 39 (default : Site)) (HAppend.hAppend [⟨20,9454138075,-948578064906,66178966525,[(39, 1550178085830)],[167,175,183,191,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,9104572042,-776109325832,64081570327,[(167, 2097396198),(47, 1860213702996)],[175,191,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,699132066,-1138293677887,5243490495,[(167, 3234590816358),(55, 1860213702996)],[183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,349566033,-948578064906,2796528264,[(183, 2446962231),(175, 61285042063),(63, 2170249320162)],[191,255]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend [⟨24,8755006009,-656707891089,70040048072,[(175, 2446962231),(111, 2170249320162)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,0,-813066912776,0,[(239, 70040048072),(191, 2796528264),(127, 2480284937328)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,39,47,55,63,75,79,95,111,127,167,175,183,191,239]⟩
def initial : Sparse.Cells := [(25, 126, 38199770933626),(24, 26, 14467992328603),(23, 45, 18948307584430),(22, 10, 16310939474887),(21, 11, 1647249224179),(20, 3, -739494971219),(19, 55, -133579085554267),(18, 15, -19759913282545),(17, 16, -62228214933128),(16, 7, -30978406890256),(15, 2, -8032764787346),(14, 24, -51794469883523),(13, 7, -5674833923936),(12, 8, -12501257617162),(11, 3, -5390029228709),(10, 9, -33679885496227),(9, 4, -9824010308496),(8, 1, -3884433050366),(7, 5, -24081741658614),(6, 2, -8489670345652),(5, 3, -15589936369172),(4, 1, -7092758848697),(3, 2, -8491767741850),(2, 1, -4246583002991),(1, 1, -4246583002991),(0, 1, -4246932569024)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,44,[]⟩]
def batchB001 : List Choice := [⟨5,61,[54,55,56,57,58]⟩,⟨7,18,[]⟩]
def batchB003 : List Choice := [⟨11,29,[13,14]⟩,⟨15,18,[6,7]⟩,⟨21,4,[]⟩,⟨23,3,[]⟩,⟨31,6,[1]⟩,⟨39,2,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨75,8,[]⟩,⟨79,4,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def batchB017 : List Choice := [⟨167,9,[1,2,3,4,5,6]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB017))⟩
end NOTTKernel.R08467

namespace NOTTKernel.R08467
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08467

namespace NOTTKernel.R08467
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08467

namespace NOTTKernel.R08467
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08467

namespace NOTTKernel.R08467
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08467

namespace NOTTKernel.R08467
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08467

namespace NOTTKernel.R08467
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08467

namespace NOTTKernel.R08467
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB017 : batchB017.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08467

namespace NOTTKernel.R08467
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB017))
end NOTTKernel.R08467

namespace NOTTKernel.R08467
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,7,11,39],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08467
