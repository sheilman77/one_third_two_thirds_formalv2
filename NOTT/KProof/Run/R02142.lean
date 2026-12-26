import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02142
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,7,23],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001622159308,[],[[66466910848300000,0,1,2],[413616587208700000,0,2,3],[481956448614500000,0,3,4],[81572017720000000,1,5],[3719068056010000000,1,6],[2317370440000000,1,0],[2317370440000000,1,1],[2317370440000000,1,2],[2317370440000000,1,3],[2317370440000000,1,4]]⟩
def wire : List Int := (([7,2,-6384557079470,23,0,0,0,381222692593,0,0,1,1,0,380990955549,0,1,0,231737044,2,1,1,380990955549,0,1,0,231737044,3,2,1,380759218505,0,2,2,463474088,1,463474088,5,2,1,380759218505,0,1,1,665132582571,7,3,1,380527481461] ++ [0,2,5,695211132,3,695211132,9,2,1,380759218505,0,1,1,4136629346175,11,3,1,380527481461,0,2,9,695211132,3,4136861083219,13,3,1,380527481461,0,2,9,665364319615,5,695211132,15,4,1,380295744417,0,3,13,926948176,11,926948176,7,926948176,18,2]) ++ ([1,380759218505,0,1,2,4820027960233,19,3,1,380527481461,0,2,18,695211132,3,4820259697277,23,4,1,380295744417,0,2,19,926948176,7,4820491434321,27,4,1,380295744417,0,2,19,4137092820263,11,926948176,31,5,1,380064007373,0,3,27,1158685220,23,1158685220,15,1158685220] ++ ([39,4,1,372370279689,0,1,7,32628807088,47,5,1,372138542645,0,2,39,1158685220,15,40786008860,55,5,1,372138542645,0,2,39,4820723171365,23,40786008860,63,6,1,371906805601,0,3,55,1390422264,47,1390422264,31,48943210632,87,5,1,8388938816,0,1,23,1859534028005] ++ [95,6,1,8157201772,0,2,87,1390422264,31,2231440833606,119,6,1,231737044,0,2,87,48943210632,55,2231440833606,127,7,1,0,0,3,119,1622159308,95,57100412404,63,2603347639207])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,87,95,119,127],23,127,-6384557079470,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,381222692593,0,2292017301670,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,87,95,119,127]⟩] [⟨1,380990955549,0,2291785564626,[(0, 231737044)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,87,95,119,127]⟩]) (HAppend.hAppend [⟨2,380990955549,0,2291785564626,[(0, 231737044)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,87,95,119,127]⟩] (HAppend.hAppend [⟨3,380759218505,0,2291322090538,[(2, 463474088),(1, 463474088)],[3,7,11,15,19,23,27,31,39,47,55,63,87,95,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,380759218505,0,2291322090538,[(1, 665132582571)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,380527481461,0,2290626879406,[(5, 695211132),(3, 695211132)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,380759218505,0,2291322090538,[(1, 4136629346175)],[9,11,13,15,27,31,47,63,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,380527481461,0,2290626879406,[(9, 695211132),(3, 4136861083219)],[11,15,27,31,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,380527481461,0,2290626879406,[(9, 665364319615),(5, 695211132)],[13,15,31,47,63,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,380295744417,0,2289699931230,[(13, 926948176),(11, 926948176),(7, 926948176)],[15,31,47,63,95,127]⟩] (List.replicate 2 (default : Site))) (HAppend.hAppend [⟨10,380759218505,0,1911721557253,[(2, 4820027960233)],[18,19,23,27,31,55,63,87,95,119,127]⟩] (HAppend.hAppend [⟨11,380527481461,0,1911026346121,[(18, 695211132),(3, 4820259697277)],[19,23,27,31,55,63,87,95,119,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,380295744417,0,1910099397945,[(19, 926948176),(7, 4820491434321)],[23,31,55,63,87,95,119,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,380295744417,0,2289699931230,[(19, 4137092820263),(11, 926948176)],[27,31,63,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,380064007373,0,2288541246010,[(27, 1158685220),(23, 1158685220),(15, 1158685220)],[31,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,372370279689,0,2605896746691,[(7, 32628807088)],[39,47,55,63,119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,372138542645,0,2604738061471,[(39, 1158685220),(15, 40786008860)],[47,63,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,372138542645,0,2233062992914,[(39, 4820723171365),(23, 40786008860)],[55,63,119,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,371906805601,0,2603347639207,[(55, 1390422264),(47, 1390422264),(31, 48943210632)],[63,127]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨19,8388938816,0,50565369940,[(23, 1859534028005)],[87,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,8157201772,0,57100412404,[(87, 1390422264),(31, 2231440833606)],[95,127]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨21,231737044,0,1622159308,[(87, 48943210632),(55, 2231440833606)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,0,0,0,[(119, 1622159308),(95, 57100412404),(63, 2603347639207)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,87,95,119]⟩
def initial : Sparse.Cells := [(22, 81, 20745231915834),(21, 15, 10431007602006),(20, 26, 6857776198814),(19, 6, 2445821939203),(18, 40, -102186400565390),(17, 9, -12391441103443),(16, 11, -50576427173774),(15, 3, -18386944441871),(14, 20, -40225204946093),(13, 6, 982250436777),(12, 6, -8711382228827),(11, 3, -4690806513183),(10, 1, -1564297382193),(9, 8, -32519246858443),(8, 2, -7300829225359),(7, 3, -6741002355357),(6, 1, -2247695996251),(5, 3, -18484830863135),(4, 1, -5719192759855),(3, 2, -12767723736676),(2, 1, -6384325342426),(1, 1, -6384325342426),(0, 1, -6384557079470)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,57,[]⟩,⟨3,22,[]⟩]
def batchB002 : List Choice := [⟨5,59,[25,26,31,32,33,34,36,40,41,42,47,48]⟩,⟨7,13,[]⟩,⟨9,5,[]⟩,⟨11,3,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩]
def batchB013 : List Choice := [⟨39,4,[]⟩,⟨47,2,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB013))⟩
end NOTTKernel.R02142

namespace NOTTKernel.R02142
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02142

namespace NOTTKernel.R02142
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02142

namespace NOTTKernel.R02142
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02142

namespace NOTTKernel.R02142
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02142

namespace NOTTKernel.R02142
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02142

namespace NOTTKernel.R02142
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02142

namespace NOTTKernel.R02142
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB013))
end NOTTKernel.R02142

namespace NOTTKernel.R02142
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,7,23],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02142
