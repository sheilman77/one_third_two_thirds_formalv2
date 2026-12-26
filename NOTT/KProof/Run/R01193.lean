import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01193
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,23,191],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10089796245895,[],[[50000000000000000,7,6,7],[2059676885036000000000,5,7,8],[147016155748200000000,26,8,20,177],[99773606550000000,1,0],[99773606550000000,1,1],[99773606550000000,1,2],[99773606550000000,1,3],[99773606550000000,1,4],[99773606550000000,1,5],[99773606550000000,1,6],[99773606550000000,1,7],[99773606550000000,1,8]]⟩
def wire : List Int := (([9,4,-24927213701414,26,0,0,0,3030119360859,0,0,1,1,1,3020142000204,0,1,0,9977360655,2,1,1,3020142000204,0,1,0,9977360655,3,2,1,3010164639549,0,2,2,19954721310,1,19954721310,5,2,1,3010164639549,0,1,1,19954721310,7,3,1,3000187278894] ++ ([0,2,5,29932081965,3,29932081965,9,2,1,3010164639549,0,1,1,19954721310,11,3,1,3000187278894,0,2,9,29932081965,3,29932081965,13,3,1,3000187278894,0,2,9,29932081965,5,29932081965,15,4,1,2990209918239,0,3,13,39909442620,11,39909442620,7,39909442620,23,4] ++ [1,6292636803275,0,1,7,-13169798097524,31,5,1,6282659442620,0,2,23,49886803275,15,-16462247621905,39,4,1,2990209918239,0,1,7,39909442620,47,5,1,2980232557584,0,2,39,49886803275,15,49886803275,55,5,1,6282659442620,0,2,39,-16462247621905,23,49886803275,63,6,1,6272682081965])) ++ ([0,3,55,59864163930,47,-19754697146286,31,59864163930,95,6,1,29932081965,0,1,31,37516364163930,127,7,1,19954721310,0,2,95,69841524585,63,43769091524585,151,5,1,7163305672548,0,1,23,-4353344346365,159,6,1,7153328311893,0,2,151,59864163930,31,-5224013215638,183,6,1,7153328311893] ++ ([0,2,151,59864163930,55,-5224013215638,191,7,1,7143350951238,0,3,183,69841524585,159,69841524585,63,-6094682084911,223,7,1,900600951238,0,2,159,43769091524585,95,-6094682084911,255,8,1,890623590583,0,3,223,79818885240,191,50021818885240,127,-6965350954184,447,8,1,6252727360655,0,1,191,7124988724664] ++ [511,9,1,0,0,2,447,56274546245895,255,8015612315247])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,447,511],26,511,-24927213701414,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3030119360859,0,22273993034223,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,447,511]⟩] (HAppend.hAppend [⟨1,3020142000204,0,22264015673568,[(0, 9977360655)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,447,511]⟩] [⟨2,3020142000204,0,22264015673568,[(0, 9977360655)],[2,3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,447,511]⟩])) (HAppend.hAppend [⟨3,3010164639549,0,22244060952258,[(2, 19954721310),(1, 19954721310)],[3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3010164639549,0,22244060952258,[(1, 19954721310)],[5,7,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3000187278894,0,22214128870293,[(5, 29932081965),(3, 29932081965)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,3010164639549,0,22244060952258,[(1, 19954721310)],[9,11,13,15,31,47,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3000187278894,0,22214128870293,[(9, 29932081965),(3, 29932081965)],[11,15,31,47,63,95,127,159,191,223,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,3000187278894,0,22214128870293,[(9, 29932081965),(5, 29932081965)],[13,15,31,47,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,2990209918239,0,22174219427673,[(13, 39909442620),(11, 39909442620),(7, 39909442620)],[15,31,47,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6292636803275,0,38686353852853,[(7, -13169798097524)],[23,31,55,63,95,127,151,159,183,191,223,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,6282659442620,0,38636467049578,[(23, 49886803275),(15, -16462247621905)],[31,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨12,2990209918239,0,25114542542637,[(7, 39909442620)],[39,47,55,63,127,183,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,2980232557584,0,25064655739362,[(39, 49886803275),(15, 49886803275)],[47,63,127,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,6282659442620,0,44879217049578,[(39, -16462247621905),(23, 49886803275)],[55,63,127,183,191,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,6272682081965,0,44819352885648,[(55, 59864163930),(47, -19754697146286),(31, 59864163930)],[63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,29932081965,0,1120102885648,[(31, 37516364163930)],[95,127,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,19954721310,0,1050261361063,[(95, 69841524585),(63, 43769091524585)],[127,255,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨18,7163305672548,0,51924386889002,[(23, -4353344346365)],[151,159,183,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,7153328311893,0,51864522725072,[(151, 59864163930),(31, -5224013215638)],[159,191,223,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨20,7153328311893,0,58107272725072,[(151, 59864163930),(55, -5224013215638)],[183,191,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,7143350951238,0,58037431200487,[(183, 69841524585),(159, 69841524585),(63, -6094682084911)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,900600951238,0,8095431200487,[(159, 43769091524585),(95, -6094682084911)],[223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,890623590583,0,8015612315247,[(223, 79818885240),(191, 50021818885240),(127, -6965350954184)],[255,511]⟩] (List.replicate 191 (default : Site)))) (HAppend.hAppend [⟨24,6252727360655,0,56274546245895,[(191, 7124988724664)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(447, 56274546245895),(255, 8015612315247)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,447]⟩
def initial : Sparse.Cells := [(25, 166, 1615990664551178),(24, 51, -2001519633704222),(23, 115, -174286976538650),(22, 25, -114608813069650),(21, 51, -2364894058662086),(20, 9, -396166808391663),(19, 14, -628735313053698),(18, 3, -127171475944119),(17, 39, 23756347128022),(16, 11, -31599278426121),(15, 28, -1170947193904672),(14, 6, -237830845645506),(13, 11, -272553086207479),(12, 3, -74482320284592),(11, 11, -444279284229351),(10, 3, -114111442905024),(9, 8, -198619520758912),(8, 2, -49734699074968),(7, 3, -74602048612452),(6, 1, -24897281619449),(5, 3, -74602048612452),(4, 1, -24897281619449),(3, 2, -49794563238898),(2, 1, -24917236340759),(1, 1, -24917236340759),(0, 1, -24927213701414)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,3,[]⟩,⟨127,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R01193

namespace NOTTKernel.R01193
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01193

namespace NOTTKernel.R01193
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01193

namespace NOTTKernel.R01193
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01193

namespace NOTTKernel.R01193
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01193

namespace NOTTKernel.R01193
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R01193

namespace NOTTKernel.R01193
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,23,191],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01193
