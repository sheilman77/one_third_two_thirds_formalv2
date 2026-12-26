import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10902
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,1,3,3,15,1],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1227645081849974913699431,[],[[6073558845850000000000000000,7,5,6],[500000000000000000,24,6,1214711769170000,8602688867880647],[18476160971392733856330000000,1,0],[18476160971392733856330000000,1,1],[18476160971392733856330000000,1,2],[18476160971392733856330000000,1,3],[18476160971392733856330000000,1,4],[18476160971392733856330000000,1,5],[18476160971392733856330000000,1,6]]⟩
def wire : List Int := (([7,0,-31190853518237,25,0,0,1,5106472276043,0,0,1,1,1,6334011950894,0,1,0,-1227539674851,3,2,1,6318801625745,0,1,1,30420650298,5,2,1,6318801625745,0,1,1,30420650298,7,3,1,6303591300596,0,2,5,45630975447,3,45630975447,11,3,1,6303591300596] ++ ([0,1,3,45630975447,15,4,1,6288380975447,0,2,11,60841300596,7,60841300596,19,3,1,6303591300596,0,1,3,45630975447,23,4,1,6288380975447,0,2,19,60841300596,7,60841300596,27,4,1,6288380975447,0,2,19,60841300596,11,60841300596,31,5,1,6273170650298,0,3] ++ [27,76051625745,23,76051625745,15,76051625745,47,5,1,30420650298,0,1,15,31289801625745,63,6,1,15210325149,0,2,47,91261950894,31,37547761950894,65,2,1,6318801625745,0,1,1,30420650298,67,3,1,6303591300596,0,2,65,45630975447,3,45630975447,69,3,1,6303591300596,0,2])) ++ ([65,45630975447,5,45630975447,71,4,1,6288380975447,0,3,69,60841300596,67,60841300596,7,60841300596,75,4,1,6288380975447,0,2,67,60841300596,11,60841300596,79,5,1,6273170650298,0,3,75,76051625745,71,76051625745,15,76051625745,83,4,1,6288380975447,0,2,67,60841300596,19,60841300596] ++ ([87,5,1,6273170650298,0,3,83,76051625745,71,76051625745,23,76051625745,91,5,1,6273170650298,0,3,83,76051625745,75,76051625745,27,76051625745,95,6,1,6257960325149,0,4,91,91261950894,87,91261950894,79,91261950894,31,91261950894,111,6,1,15210325149,0,2,79,37547761950894,47,91261950894] ++ [127,7,1,0,0,3,111,106472276043,95,43805722276043,63,106472276043])))
def view : Image := ⟨[0,1,3,5,7,11,15,19,23,27,31,47,63,65,67,69,71,75,79,83,87,91,95,111,127],25,127,-31190853518237,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5106472276043,0,30396889104172,[],[0,1,3,5,7,11,15,19,23,27,31,47,63,65,67,69,71,75,79,83,87,91,95,111,127]⟩] (HAppend.hAppend [⟨1,6334011950894,0,31624428779023,[(0, -1227539674851)],[1,3,5,7,11,15,19,23,27,31,47,63,65,67,69,71,75,79,83,87,91,95,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨2,6318801625745,0,31594008128725,[(1, 30420650298)],[3,7,11,15,19,23,27,31,47,63,67,71,75,79,83,87,91,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨3,6318801625745,0,31594008128725,[(1, 30420650298)],[5,7,15,23,31,47,63,69,71,79,87,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨4,6303591300596,0,31548377153278,[(5, 45630975447),(3, 45630975447)],[7,15,23,31,47,63,71,79,87,95,111,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨5,6303591300596,0,31548377153278,[(3, 45630975447)],[11,15,27,31,47,63,75,79,91,95,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,6288380975447,0,31487535852682,[(11, 60841300596),(7, 60841300596)],[15,31,47,63,79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨7,6303591300596,0,37791127153278,[(3, 45630975447)],[19,23,27,31,63,83,87,91,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨8,6288380975447,0,37730285852682,[(19, 60841300596),(7, 60841300596)],[23,31,63,87,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨9,6288380975447,0,37730285852682,[(19, 60841300596),(11, 60841300596)],[27,31,63,91,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨10,6273170650298,0,37654234226937,[(27, 76051625745),(23, 76051625745),(15, 76051625745)],[31,63,95,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨11,30420650298,0,197734226937,[(15, 31289801625745)],[47,63,111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,15210325149,0,106472276043,[(47, 91261950894),(31, 37547761950894)],[63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨13,6318801625745,0,37836758128725,[(1, 30420650298)],[65,67,69,71,75,79,83,87,91,95,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨14,6303591300596,0,37791127153278,[(65, 45630975447),(3, 45630975447)],[67,71,75,79,83,87,91,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,6303591300596,0,37791127153278,[(65, 45630975447),(5, 45630975447)],[69,71,79,87,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨16,6288380975447,0,37730285852682,[(69, 60841300596),(67, 60841300596),(7, 60841300596)],[71,79,87,95,111,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨17,6288380975447,0,37730285852682,[(67, 60841300596),(11, 60841300596)],[75,79,91,95,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,6273170650298,0,37654234226937,[(75, 76051625745),(71, 76051625745),(15, 76051625745)],[79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,6288380975447,0,43973035852682,[(67, 60841300596),(19, 60841300596)],[83,87,91,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨20,6273170650298,0,43896984226937,[(83, 76051625745),(71, 76051625745),(23, 76051625745)],[87,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,6273170650298,0,43896984226937,[(83, 76051625745),(75, 76051625745),(27, 76051625745)],[91,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨22,6257960325149,0,43805722276043,[(91, 91261950894),(87, 91261950894),(79, 91261950894),(31, 91261950894)],[95,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨23,15210325149,0,106472276043,[(79, 37547761950894),(47, 91261950894)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,0,0,0,[(111, 106472276043),(95, 43805722276043),(63, 106472276043)],[127]⟩]))))))).toArray,[0,1,3,5,7,11,15,19,23,27,31,47,63,65,67,69,71,75,79,83,87,91,95,111]⟩
def initial : Sparse.Cells := [(24, 66, 571873348671710),(23, 15, 61406449648380),(22, 40, -1284567467604320),(21, 8, -257643589128016),(20, 12, -386465383692024),(19, 3, -96844500800241),(18, 12, -386465383692024),(17, 3, -96844500800241),(16, 6, -193689001600482),(15, 2, -64684683134686),(14, 2, -64684683134686),(13, 1, -32387972542790),(12, 11, 40037196408812),(11, 3, -2975095923006),(10, 8, -257643589128016),(9, 2, -64563000533494),(8, 3, -96844500800241),(7, 1, -32342341567343),(6, 3, -96844500800241),(5, 1, -32342341567343),(4, 2, -64684683134686),(3, 1, -32387972542790),(2, 1, -32387972542790),(1, 1, -32418393193088),(0, 1, -31190853518237)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,16,[1,2,3,4,5,6,7,8,9,10,11,12,13,14,15]⟩,⟨63,0,[]⟩,⟨65,0,[]⟩,⟨67,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨83,0,[]⟩,⟨87,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10902

namespace NOTTKernel.R10902
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10902

namespace NOTTKernel.R10902
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10902

namespace NOTTKernel.R10902
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10902

namespace NOTTKernel.R10902
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10902

namespace NOTTKernel.R10902
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10902

namespace NOTTKernel.R10902
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,1,3,3,15,1],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10902
