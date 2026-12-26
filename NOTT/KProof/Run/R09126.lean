import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09126
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,63,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10024137671293,[],[[180061246385000000,4,4,5],[40996937680750000,7,5,6],[21076726481500000000,1,8],[1994703083402000000000,5,6,8],[26819634770000000,1,0],[26819634770000000,1,1],[26819634770000000,1,2],[26819634770000000,1,3],[26819634770000000,1,4],[26819634770000000,1,5],[26819634770000000,1,6],[26819634770000000,1,7]]⟩
def wire : List Int := (([9,7,-19895147926635,24,0,0,0,2129128355963,0,0,1,1,0,2126446392486,0,1,0,2681963477,2,1,0,2126446392486,0,1,0,2681963477,3,2,1,2123764429009,0,2,2,5363926954,1,5363926954,5,2,1,5268530985836,0,1,1,-6284169186700,7,3,1,5265849022359] ++ [0,2,5,8045890431,3,-9426253780050,11,3,1,2121082465532,0,1,3,8045890431,15,4,1,5394251646251,0,2,11,-13092676722876,7,-513610495568,21,3,1,3334151971141,0,1,5,5803137044085,23,4,1,3331470007664,0,2,21,10727853908,7,7737516058780,31,5,1,3459872631556,0,2]) ++ ([23,-642013119460,15,9671895073475,47,5,1,1942424905126,0,1,15,17259133705625,63,6,1,8045890431,0,2,47,11606274088170,31,20710960446750,69,3,1,5376136623630,0,1,5,-322816913382,71,4,1,5373454660153,0,2,69,10727853908,7,-430422551176,79,5,1,5501857284045,0,2,71,-642013119460] ++ ([15,-538028188970,85,4,1,3441757608935,0,2,69,7737516058780,21,-430422551176,87,5,1,3439075645458,0,3,85,13409817385,71,9671895073475,23,-538028188970,95,6,1,3567478269350,0,3,87,-770415743352,79,11606274088170,31,-645633826764,111,6,1,2050030542920,0,2,79,20710960446750,47,-645633826764,127,7] ++ [1,115651528225,0,3,111,13540653102865,95,24162787187875,63,-753239464558,191,7,1,5363926954,0,1,63,18773744339,255,8,1,112969564748,0,2,191,-860845102352,127,21455707816,511,9,1,0,0,1,255,1016726082732])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,191,255,511],24,511,-19895147926635,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2129128355963,0,15963477576500,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,191,255,511]⟩] [⟨1,2126446392486,0,15960795613023,[(0, 2681963477)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,191,255,511]⟩]) (HAppend.hAppend [⟨2,2126446392486,0,15960795613023,[(0, 2681963477)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,191,255,511]⟩] (HAppend.hAppend [⟨3,2123764429009,0,15955431686069,[(2, 5363926954),(1, 5363926954)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,191,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5268530985836,0,26057466950002,[(1, -6284169186700)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5265849022359,0,27981118110789,[(5, 8045890431),(3, -9426253780050)],[7,15,23,31,47,63,71,79,87,95,111,127,191,255,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,2121082465532,0,15947385795638,[(3, 8045890431)],[11,15,31,47,63,79,95,111,127,191,255,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,5394251646251,0,29040062518514,[(11, -13092676722876),(7, -513610495568)],[15,31,47,63,79,95,111,127,191,255,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,3334151971141,0,20254329905917,[(5, 5803137044085)],[21,23,31,63,85,87,95,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3331470007664,0,20243602052009,[(21, 10727853908),(7, 7737516058780)],[23,31,63,87,95,127,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,3459872631556,0,20885615171469,[(23, -642013119460),(15, 9671895073475)],[31,63,95,127,191,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨11,1942424905126,0,11780928812889,[(15, 17259133705625)],[47,63,111,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,8045890431,0,174654724719,[(47, 11606274088170),(31, 20710960446750)],[63,127,191,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨13,5376136623630,0,32181479111236,[(5, -322816913382)],[69,71,79,85,87,95,111,127,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨14,5373454660153,0,34102448308546,[(69, 10727853908),(7, -430422551176)],[71,79,87,95,111,127,255,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,5501857284045,0,35289795340163,[(71, -642013119460),(15, -538028188970)],[79,95,111,127,255,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,3441757608935,0,24443963052456,[(69, 7737516058780),(21, -430422551176)],[85,87,95,127,255,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,3439075645458,0,24430553235071,[(85, 13409817385),(71, 9671895073475),(23, -538028188970)],[87,95,127,255,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,3567478269350,0,25200968978423,[(87, -770415743352),(79, 11606274088170),(31, -645633826764)],[95,127,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,2050030542920,0,14578834893413,[(79, 20710960446750),(47, -645633826764)],[111,127,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,115651528225,0,1038181790548,[(111, 13540653102865),(95, 24162787187875),(63, -753239464558)],[127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨21,5363926954,0,155880980380,[(63, 18773744339)],[191,255,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨22,112969564748,0,1016726082732,[(191, -860845102352),(127, 21455707816)],[255,511]⟩] (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨23,0,0,0,[(255, 1016726082732)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,191,255]⟩
def initial : Sparse.Cells := [(23, 70, 178133850200076),(22, 70, 106963024408836),(21, 14, -9724780899328),(20, 56, 127538117103396),(19, 14, -152926538994304),(18, 28, -565129562779024),(17, 10, -197524385210874),(16, 2, -39565856661409),(15, 9, -270113084293422),(14, 4, -112575292754795),(13, 1, -26499452063240),(12, 14, -9987613320074),(11, 5, -65983929587812),(10, 9, -188433698193862),(9, 4, -81945522967460),(8, 1, -20373498105773),(7, 5, -152279598115937),(6, 2, -39758112291546),(5, 3, -84795300891935),(4, 1, -26176635149858),(3, 2, -39774204072408),(2, 1, -19892465963158),(1, 1, -19892465963158),(0, 1, -19895147926635)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,2,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,1,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,5,[]⟩,⟨63,4,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09126

namespace NOTTKernel.R09126
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09126

namespace NOTTKernel.R09126
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09126

namespace NOTTKernel.R09126
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09126

namespace NOTTKernel.R09126
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09126

namespace NOTTKernel.R09126
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09126

namespace NOTTKernel.R09126
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,63,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09126
