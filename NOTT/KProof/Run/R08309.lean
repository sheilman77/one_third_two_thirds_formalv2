import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08309
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,15,79],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004532669071,[],[[299097925512000000,0,3,4],[339239544527200000,0,4,5],[336123537103000000,0,5,6],[2338693270400000,4,5,6],[2325695795070000000,1,7],[5665836340000000,1,0],[5665836340000000,1,1],[5665836340000000,1,2],[5665836340000000,1,3],[5665836340000000,1,4],[5665836340000000,1,5],[5665836340000000,1,6]]⟩
def wire : List Int := (([8,7,-5440790694843,25,0,0,0,236535664943,0,0,1,1,0,235969081309,0,1,0,566583634,2,1,0,235969081309,0,1,0,566583634,3,2,1,235402497675,0,2,2,1133167268,1,1133167268,5,2,1,237105066376,0,1,1,-2271970134,7,3,1,236538482742] ++ ([0,2,5,1699750902,3,-3407955201,11,3,1,234835914041,0,1,3,1699750902,15,4,1,237674467809,0,2,11,-11354215072,7,-4543940268,21,3,1,236538482742,0,1,5,2992679006022,23,4,1,235971899108,0,2,21,2266334536,7,2993245589656,31,5,1,237107884175,0,2] ++ [23,-5679925335,15,2832918170,37,3,1,211448981338,0,1,5,3469363700386,39,4,1,210882397704,0,2,37,2266334536,7,3495019785424,47,5,1,212018382771,0,2,39,-5679925335,15,3520675870462,53,4,1,210882397704,0,2,37,2993245589656,21,102624340152,55,5,1,210315814070,0,3])) ++ ([53,2832918170,39,2993812173290,23,128280425190,63,6,1,211451799137,0,3,55,-6815910402,47,3399501804,31,153936510228,79,5,1,258792248179,0,1,15,3255646469180,95,6,1,258225664545,0,2,79,3399501804,31,3234528688810,111,6,1,233136163141,0,2,79,3546331955500,47,-126706682220,127,7] ++ ([1,232569579507,0,3,111,3966085438,95,179592595266,63,-147824462590,207,6,1,26222668672,0,1,79,1395417477042,223,7,1,25656085038,0,2,207,3966085438,95,1627987056549,239,7,1,566583634,0,2,207,3571988040538,111,1627987056549,255,8,1,0,0,3,239,4532669072,223,205248680304] ++ [127,1860556636056])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,207,223,239,255],25,255,-5440790694843,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,236535664943,0,1861546888596,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,207,223,239,255]⟩] [⟨1,235969081309,0,1860980304962,[(0, 566583634)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,235969081309,0,1860980304962,[(0, 566583634)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend [⟨3,235402497675,0,1859847137694,[(2, 1133167268),(1, 1133167268)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,237105066376,0,1866657412498,[(1, -2271970134)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,236538482742,0,1864957661596,[(5, 1699750902),(3, -3407955201)],[7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,234835914041,0,1858147386792,[(3, 1699750902)],[11,15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,237674467809,0,1869501601864,[(11, -11354215072),(7, -4543940268)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,236538482742,0,1811373521386,[(5, 2992679006022)],[21,23,31,53,55,63,95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,235971899108,0,1834196688254,[(21, 2266334536),(7, 2993245589656)],[23,31,55,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,237107884175,0,1866668683694,[(23, -5679925335),(15, 2832918170)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,211448981338,0,1502399452602,[(5, 3469363700386)],[37,39,47,53,55,63,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨12,210882397704,0,1500133118066,[(37, 2266334536),(7, 3495019785424)],[39,47,55,63,111,127,239,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,212018382771,0,1505813043401,[(39, -5679925335),(15, 3520675870462)],[47,63,111,127,239,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,210882397704,0,1708749181234,[(37, 2993245589656),(21, 102624340152)],[53,55,63,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,210315814070,0,1705916263064,[(53, 2832918170),(39, 2993812173290),(23, 128280425190)],[55,63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,211451799137,0,1712732173466,[(55, -6815910402),(47, 3399501804),(31, 153936510228)],[63,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨17,258792248179,0,1604632242784,[(15, 3255646469180)],[79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,258225664545,0,1833235736853,[(79, 3399501804),(31, 3234528688810)],[95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,233136163141,0,1632519725621,[(79, 3546331955500),(47, -126706682220)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,232569579507,0,1860556636056,[(111, 3966085438),(95, 179592595266),(63, -147824462590)],[127,255]⟩] (HAppend.hAppend (List.replicate 79 (default : Site)) [⟨21,26222668672,0,209214765742,[(79, 1395417477042)],[207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,25656085038,0,205248680304,[(207, 3966085438),(95, 1627987056549)],[223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨23,566583634,0,4532669072,[(207, 3571988040538),(111, 1627987056549)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,0,0,0,[(239, 4532669072),(223, 205248680304),(127, 1860556636056)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,207,223,239]⟩
def initial : Sparse.Cells := [(24, 94, 41100140048170),(23, 19, 24834919243749),(22, 19, -39956504089),(21, 5, -3981597034641),(20, 56, -91871839948770),(19, 14, -11835242715986),(18, 14, -18870008688324),(17, 5, -10958684419851),(16, 28, -59597325121796),(15, 10, -6438252215626),(14, 2, -1327079526470),(13, 9, -17467857933655),(12, 4, -7811600818874),(11, 1, -1973132380957),(10, 9, -37039079976783),(9, 4, -9793608100542),(8, 1, -2449817075321),(7, 5, -27236916765751),(6, 2, -10874782386078),(5, 3, -16325794128725),(4, 1, -5442496081343),(3, 2, -10878181887882),(2, 1, -5440224111209),(1, 1, -5440224111209),(0, 1, -5440790694843)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,92,[87,88,89,90,91]⟩]
def batchB001 : List Choice := [⟨5,59,[54,55,56,57,58]⟩,⟨7,35,[30,31,32,33,34]⟩]
def batchB003 : List Choice := [⟨11,44,[37,38,39,40,41]⟩,⟨15,25,[18,19,20,21,22]⟩,⟨21,8,[]⟩,⟨23,6,[]⟩,⟨31,4,[]⟩,⟨37,3,[]⟩]
def batchB009 : List Choice := [⟨39,2,[]⟩,⟨47,2,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,1,[]⟩,⟨79,11,[4,5,6,7,8,9]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨207,42,[1,2,3,4,5,6,7,8,10,11,12,13,15,16,17,18,20,21,22,23,25,26,27,28,30,31,32,33,35,36,37,39,40]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB009))⟩
end NOTTKernel.R08309

namespace NOTTKernel.R08309
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08309

namespace NOTTKernel.R08309
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08309

namespace NOTTKernel.R08309
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08309

namespace NOTTKernel.R08309
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08309

namespace NOTTKernel.R08309
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08309

namespace NOTTKernel.R08309
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08309

namespace NOTTKernel.R08309
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08309

namespace NOTTKernel.R08309
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB009))
end NOTTKernel.R08309

namespace NOTTKernel.R08309
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,15,79],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08309
