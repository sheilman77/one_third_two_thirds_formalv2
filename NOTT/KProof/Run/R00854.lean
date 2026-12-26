import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00854
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,1,35],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10111111111112,[],[[186921315608400000,0,1,2],[114502642098900000,0,4,6],[45360737451600000,3,1,2,1],[32660765242060000,7,4,5],[16489112779760000000,1,6],[1633038262103000000000,5,5,6],[158730158730000000,1,0],[158730158730000000,1,1],[158730158730000000,1,2],[158730158730000000,1,3],[158730158730000000,1,4],[158730158730000000,1,5]]⟩
def wire : List Int := (([7,3,-13284877033099,28,0,0,0,1786334859042,0,0,1,1,1,4215283425364,0,1,0,-2428948566322,2,1,1,1274668982824,0,1,0,511665876218,3,2,1,3703617549146,0,2,2,-4857897132644,1,1023331752436,5,2,1,4653017784007,0,1,1,993744438798,7,3,1,4141351907789] ++ ([0,2,5,1534997628654,3,-1313203075929,9,2,1,4199410409491,0,1,1,31746031746,11,3,1,3687744533273,0,2,9,1534997628654,3,47619047619,13,3,1,4637144768134,0,2,9,556010080155,5,47619047619,15,4,1,4125478891916,0,3,13,2046663504872,11,-1750937434572,7,63492063492,23,4] ++ [1,47619047619,0,1,7,16374931440680,31,5,1,31746031746,0,2,23,79365079365,15,20468664300850,33,2,1,4199410409491,0,1,1,31746031746,35,3,1,3687744533273,0,2,33,1534997628654,3,47619047619,37,3,1,4637144768134,0,2,33,556010080155,5,47619047619,39,4,1,4125478891916])) ++ ([0,3,37,2046663504872,35,-1750937434572,7,63492063492,41,3,1,4183537393618,0,2,33,47619047619,9,47619047619,43,4,1,3671871517400,0,3,41,2046663504872,35,63492063492,11,63492063492,45,4,1,4621271752261,0,3,41,118275721512,37,63492063492,13,63492063492,47,5,1,4109605876043,0,4] ++ ([45,2558329381090,43,-2188671793215,39,79365079365,15,79365079365,55,5,1,31746031746,0,2,39,20468664300850,23,79365079365,63,6,1,15873015873,0,3,55,95238095238,47,24562397161020,31,95238095238,99,4,1,3671871517400,0,1,35,1208518484481,103,5,1,4109605876043,0,2,99,-2188671793215,39,1224391500354] ++ [107,5,1,3655998501527,0,2,99,79365079365,43,1224391500354,111,6,1,4093732860170,0,3,107,-2626406151858,103,95238095238,47,1240264516227,119,6,1,15873015873,0,2,103,24562397161020,55,95238095238,127,7,1,0,0,3,119,111111111111,111,28656130021190,63,111111111111])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,33,35,37,39,41,43,45,47,55,63,99,103,107,111,119,127],28,127,-13284877033099,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1786334859042,0,11001211394039,[],[0,1,2,3,5,7,9,11,13,15,23,31,33,35,37,39,41,43,45,47,55,63,99,103,107,111,119,127]⟩] (HAppend.hAppend [⟨1,4215283425364,0,16370774402901,[(0, -2428948566322)],[1,3,5,7,9,11,13,15,23,31,33,35,37,39,41,43,45,47,55,63,99,103,107,111,119,127]⟩] [⟨2,1274668982824,0,10489545517821,[(0, 511665876218)],[2,3,7,11,15,23,31,35,39,43,47,55,63,99,103,107,111,119,127]⟩])) (HAppend.hAppend [⟨3,3703617549146,0,15347442650465,[(2, -4857897132644),(1, 1023331752436)],[3,7,11,15,23,31,35,39,43,47,55,63,99,103,107,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4653017784007,0,18195643355048,[(1, 993744438798)],[5,7,13,15,23,31,37,39,45,47,55,63,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4141351907789,0,16660645726394,[(5, 1534997628654),(3, -1313203075929)],[7,15,23,31,39,47,55,63,103,111,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,4199410409491,0,20459073701281,[(1, 31746031746)],[9,11,13,15,31,41,43,45,47,63,107,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,3687744533273,0,18924076072627,[(9, 1534997628654),(3, 47619047619)],[11,15,31,43,47,63,107,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,4637144768134,0,22721677012071,[(9, 556010080155),(5, 47619047619)],[13,15,31,45,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4125478891916,0,20675013507199,[(13, 2046663504872),(11, -1750937434572),(7, 63492063492)],[15,31,47,63,111,127]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,47619047619,0,285714285714,[(7, 16374931440680)],[23,31,55,63,119,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,31746031746,0,206349206349,[(23, 79365079365),(15, 20468664300850)],[31,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,4199410409491,0,20459073701281,[(1, 31746031746)],[33,35,37,39,41,43,45,47,55,63,99,103,107,111,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,3687744533273,0,18924076072627,[(33, 1534997628654),(3, 47619047619)],[35,39,43,47,55,63,99,103,107,111,119,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,4637144768134,0,22721677012071,[(33, 556010080155),(5, 47619047619)],[37,39,45,47,55,63,103,111,119,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨15,4125478891916,0,20675013507199,[(37, 2046663504872),(35, -1750937434572),(7, 63492063492)],[39,47,55,63,103,111,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨16,4183537393618,0,24531499983788,[(33, 47619047619),(9, 47619047619)],[41,43,45,47,63,107,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,3671871517400,0,22484836478916,[(41, 2046663504872),(35, 63492063492),(11, 63492063492)],[43,47,63,107,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨18,4621271752261,0,27231837653221,[(41, 118275721512),(37, 63492063492),(13, 63492063492)],[45,47,63,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,4109605876043,0,24673508272131,[(45, 2558329381090),(43, -2188671793215),(39, 79365079365),(15, 79365079365)],[47,63,111,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,31746031746,0,206349206349,[(39, 20468664300850),(23, 79365079365)],[55,63,119,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,15873015873,0,111111111111,[(55, 95238095238),(47, 24562397161020),(31, 95238095238)],[63,127]⟩] (HAppend.hAppend (List.replicate 35 (default : Site)) [⟨22,3671871517400,0,22484836478916,[(35, 1208518484481)],[99,103,107,111,119,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨23,4109605876043,0,24673508272131,[(99, -2188671793215),(39, 1224391500354)],[103,111,119,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,3655998501527,0,26029723869332,[(99, 79365079365),(43, 1224391500354)],[107,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨25,4093732860170,0,28656130021190,[(107, -2626406151858),(103, 95238095238),(47, 1240264516227)],[111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,15873015873,0,111111111111,[(103, 24562397161020),(55, 95238095238)],[119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,0,0,0,[(119, 111111111111),(111, 28656130021190),(63, 111111111111)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,33,35,37,39,41,43,45,47,55,63,99,103,107,111,119]⟩
def initial : Sparse.Cells := [(27, 126, 1232470986240431),(26, 22, 146146169052473),(25, 52, -769038674393058),(24, 11, -152256196895925),(23, 11, -164792852408313),(22, 3, -42747890526850),(21, 52, 357022508256922),(20, 11, 39705033641948),(19, 30, -461354711952810),(18, 6, -90375464544168),(17, 8, -119541533610002),(16, 2, -31268921040112),(15, 8, -125274078504650),(14, 2, -29798531600524),(13, 3, -46373445980293),(12, 1, -15682079567675),(11, 11, 39705033641948),(10, 3, 991702501703),(9, 8, -125274078504650),(8, 2, -29798531600524),(7, 3, -46373445980293),(6, 1, -15682079567675),(5, 3, -48133091820337),(4, 1, -14720081160623),(3, 2, -32321602136510),(2, 1, -12773211156881),(1, 1, -15713825599421),(0, 1, -13284877033099)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,1,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨33,0,[]⟩,⟨35,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨41,0,[]⟩,⟨43,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨99,0,[]⟩,⟨103,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00854

namespace NOTTKernel.R00854
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00854

namespace NOTTKernel.R00854
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00854

namespace NOTTKernel.R00854
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00854

namespace NOTTKernel.R00854
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00854

namespace NOTTKernel.R00854
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00854

namespace NOTTKernel.R00854
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,1,35],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00854
