import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08344
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,23,53],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004991325345,[],[[649567432966100000,0,3,4],[210285178439700000,0,4,5],[6196548284040000,7,4,5],[1627881448030000000,1,6],[6202787440720000000,1,7],[6239156680000000,1,0],[6239156680000000,1,1],[6239156680000000,1,2],[6239156680000000,1,3],[6239156680000000,1,4],[6239156680000000,1,5]]⟩
def wire : List Int := (([8,7,-9847801484130,26,0,0,0,786810382882,0,0,1,1,0,786186467214,0,1,0,623915668,2,1,0,786186467214,0,1,0,623915668,3,2,1,785562551546,0,2,2,1247831336,1,1247831336,5,2,1,939577759146,0,1,1,-306782583864,7,3,1,938953843478] ++ ([0,2,5,1871747004,3,-460173875796,11,3,1,784938635878,0,1,3,1871747004,15,4,1,938329927810,0,2,11,-613565167728,7,2495662672,21,3,1,165283807475,0,1,5,8818556184674,23,4,1,164659891807,0,2,21,2495662672,7,9592850136345,31,5,1,164035976139,0,2] ++ [23,3119578340,15,3871469758355,37,3,1,1558608671882,0,1,5,245759046189,39,4,1,1557984756214,0,2,37,2495662672,7,-373271866547,47,5,1,1557360840546,0,2,39,3119578340,15,-992302779283,53,4,1,784314720211,0,2,37,9592850136345,21,-2476123650944,55,5,1,783690804543,0,3])) ++ ([53,3119578340,39,10367144088016,23,-3095154563680,63,6,1,783066888875,0,3,55,3743494008,47,4645763710026,31,-3714185476416,87,5,1,1871747004,0,1,23,813940724015,95,6,1,1247831336,0,2,87,3743494008,31,976728868818,119,6,1,620902659740,0,2,87,-3714185476416,55,976728868818,127,7] ++ ([1,620278744072,0,3,119,4367409676,95,-4333216389152,63,1139517013621,181,5,1,164035976139,0,1,53,3101393720360,183,6,1,163412060471,0,2,181,3743494008,55,3721672464432,191,7,1,162788144803,0,2,183,4367409676,63,4341951208504,247,7,1,623915668,0,2,183,1139517013621,119,4341951208504] ++ [255,8,1,0,0,3,247,4991325344,191,1302305158424,127,4962229952576])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,87,95,119,127,181,183,191,247,255],26,255,-9847801484130,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,786810382882,0,4867390516877,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,87,95,119,127,181,183,191,247,255]⟩] (HAppend.hAppend [⟨1,786186467214,0,4866766601209,[(0, 623915668)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,87,95,119,127,181,183,191,247,255]⟩] [⟨2,786186467214,0,4866766601209,[(0, 623915668)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,183,191,247,255]⟩])) (HAppend.hAppend [⟨3,785562551546,0,4865518769873,[(2, 1247831336),(1, 1247831336)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,939577759146,0,5481579600273,[(1, -306782583864)],[5,7,15,21,23,31,37,39,47,53,55,63,87,95,119,127,181,183,191,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,938953843478,0,5479707853269,[(5, 1871747004),(3, -460173875796)],[7,15,23,31,39,47,55,63,87,95,119,127,183,191,247,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,784938635878,0,4863647022869,[(3, 1871747004)],[11,15,31,47,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,938329927810,0,5477212190597,[(11, -613565167728),(7, 2495662672)],[15,31,47,63,95,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,165283807475,0,1449193444119,[(5, 8818556184674)],[21,23,31,53,55,63,87,95,119,127,181,183,191,247,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,164659891807,0,1446697781447,[(21, 2495662672),(7, 9592850136345)],[23,31,55,63,87,95,119,127,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,164035976139,0,1605742432242,[(23, 3119578340),(15, 3871469758355)],[31,63,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨11,1558608671882,0,10295635317966,[(5, 245759046189)],[37,39,47,53,55,63,119,127,181,183,191,247,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨12,1557984756214,0,10293139655294,[(37, 2495662672),(7, -373271866547)],[39,47,55,63,119,127,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,1557360840546,0,10290020076954,[(39, 3119578340),(15, -992302779283)],[47,63,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,784314720211,0,4249645553333,[(37, 9592850136345),(21, -2476123650944)],[53,55,63,119,127,181,183,191,247,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,783690804543,0,4866180803397,[(53, 3119578340),(39, 10367144088016),(23, -3095154563680)],[55,63,119,127,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,783066888875,0,5644256366928,[(55, 3743494008),(47, 4645763710026),(31, -3714185476416)],[63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨17,1871747004,0,632757057432,[(23, 813940724015)],[87,95,119,127,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨18,1247831336,0,629013563424,[(87, 3743494008),(31, 976728868818)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨19,620902659740,0,4346942533848,[(87, -3714185476416),(55, 976728868818)],[119,127,247,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,620278744072,0,4962229952576,[(119, 4367409676),(95, -4333216389152),(63, 1139517013621)],[127,255]⟩] (List.replicate 53 (default : Site)))) (HAppend.hAppend [⟨21,164035976139,0,1148251832973,[(53, 3101393720360)],[181,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨22,163412060471,0,1144508338965,[(181, 3743494008),(55, 3721672464432)],[183,191,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,162788144803,0,1302305158424,[(183, 4367409676),(63, 4341951208504)],[191,255]⟩] (List.replicate 55 (default : Site)))) (HAppend.hAppend [⟨24,623915668,0,4991325344,[(183, 1139517013621),(119, 4341951208504)],[247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,0,0,0,[(247, 4991325344),(191, 1302305158424),(127, 4962229952576)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,87,95,119,127,181,183,191,247]⟩
def initial : Sparse.Cells := [(25, 121, 166219105814627),(24, 26, 68326994647147),(23, 40, -4965289387035),(22, 12, 19158968948921),(21, 2, 2075908852332),(20, 55, -222287227633069),(19, 14, -25293495384282),(18, 13, -26878238216483),(17, 4, -62890631051),(16, 28, -145751301090180),(15, 10, -20141151535747),(14, 2, -4126878588388),(13, 9, -98410907216177),(12, 4, -41789816674272),(11, 1, -9908201106137),(10, 9, -35620881380826),(9, 4, -3318653527111),(8, 1, -1335403967652),(7, 5, -51672054958850),(6, 2, -19688115980244),(5, 3, -30764295631166),(4, 1, -10153960152326),(3, 2, -19691859474252),(2, 1, -9847177568462),(1, 1, -9847177568462),(0, 1, -9847801484130)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,67,[]⟩]
def batchB001 : List Choice := [⟨5,37,[]⟩,⟨7,31,[]⟩]
def batchB003 : List Choice := [⟨11,29,[]⟩,⟨15,13,[]⟩,⟨21,7,[]⟩,⟨23,6,[]⟩,⟨31,4,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,2,[]⟩,⟨95,1,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨181,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003))⟩
end NOTTKernel.R08344

namespace NOTTKernel.R08344
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08344

namespace NOTTKernel.R08344
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08344

namespace NOTTKernel.R08344
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08344

namespace NOTTKernel.R08344
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08344

namespace NOTTKernel.R08344
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08344

namespace NOTTKernel.R08344
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08344

namespace NOTTKernel.R08344
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB003))
end NOTTKernel.R08344

namespace NOTTKernel.R08344
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,23,53],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08344
