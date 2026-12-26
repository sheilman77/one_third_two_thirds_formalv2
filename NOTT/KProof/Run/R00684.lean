import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00684
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,7,19],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003332455812,[],[[365874014523300000,0,2,3],[552721264298800000,0,3,4],[18800273635100000,0,5,6],[31302223771400000000,25,6,20,157],[4760651160000000,1,0],[4760651160000000,1,1],[4760651160000000,1,2],[4760651160000000,1,3],[4760651160000000,1,4],[4760651160000000,1,5],[4760651160000000,1,6]]⟩
def wire : List Int := (([7,4,-8060400063816,24,0,0,0,629376931240,0,0,1,1,1,628900866124,0,1,0,476065116,2,1,1,628900866124,0,1,0,476065116,3,2,1,628424801008,0,2,2,952130232,1,952130232,5,2,1,628424801008,0,1,1,952130232,7,3,1,627948735892] ++ [0,2,5,1428195348,3,1428195348,9,2,1,628424801008,0,1,1,3659692275465,11,3,1,627948735892,0,2,9,1428195348,3,3660168340581,13,3,1,627948735892,0,2,9,1428195348,5,1428195348,15,4,1,627472670776,0,3,13,1904260464,11,1904260464,7,1904260464,19,3]) ++ ([1,627948735892,0,1,3,5528640838336,23,4,1,627472670776,0,2,19,1904260464,7,5529116903452,27,4,1,627472670776,0,2,19,3660644405697,11,1904260464,31,5,1,626996605660,0,3,27,2380325580,23,2380325580,15,2380325580,39,4,1,627472670776,0,1,7,1904260464,47,5] ++ ([1,626996605660,0,2,39,2380325580,15,2380325580,55,5,1,626996605660,0,2,39,5529592968568,23,2380325580,63,6,1,626520540544,0,3,55,2856390696,47,2856390696,31,2856390696,83,4,1,1428195348,0,1,19,2694084898527,87,5,1,952130232,0,2,83,2380325580,23,3320605439071] ++ [91,5,1,952130232,0,2,83,3661120470813,27,3320605439071,95,6,1,476065116,0,3,91,2856390696,87,2856390696,31,3947125979615,119,6,1,476065116,0,2,87,2856390696,55,3759123243264,127,7,1,0,0,3,119,3332455812,95,3332455812,63,4385643783808])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,83,87,91,95,119,127],24,127,-8060400063816,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,629376931240,0,3957599412167,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,83,87,91,95,119,127]⟩] [⟨1,628900866124,0,3957123347051,[(0, 476065116)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,83,87,91,95,119,127]⟩]) (HAppend.hAppend [⟨2,628900866124,0,3957123347051,[(0, 476065116)],[2,3,7,11,15,19,23,27,31,39,47,55,63,83,87,91,95,119,127]⟩] (HAppend.hAppend [⟨3,628424801008,0,3956171216819,[(2, 952130232),(1, 952130232)],[3,7,11,15,19,23,27,31,39,47,55,63,83,87,91,95,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,628424801008,0,3956171216819,[(1, 952130232)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,627948735892,0,3954743021471,[(5, 1428195348),(3, 1428195348)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,628424801008,0,3330126741391,[(1, 3659692275465)],[9,11,13,15,27,31,47,63,91,95,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,627948735892,0,3328698546043,[(9, 1428195348),(3, 3660168340581)],[11,15,27,31,47,63,91,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,627948735892,0,3954743021471,[(9, 1428195348),(5, 1428195348)],[13,15,31,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,627472670776,0,3952838761007,[(13, 1904260464),(11, 1904260464),(7, 1904260464)],[15,31,47,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨10,627948735892,0,2702654070615,[(3, 5528640838336)],[19,23,27,31,55,63,83,87,91,95,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨11,627472670776,0,3326794285579,[(19, 1904260464),(7, 5529116903452)],[23,31,55,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,627472670776,0,3326794285579,[(19, 3660644405697),(11, 1904260464)],[27,31,63,91,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,626996605660,0,3950458435427,[(27, 2380325580),(23, 2380325580),(15, 2380325580)],[31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,627472670776,0,4390880500084,[(7, 1904260464)],[39,47,55,63,119,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,626996605660,0,4388500174504,[(39, 2380325580),(15, 2380325580)],[47,63,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,626996605660,0,3762455699076,[(39, 5529592968568),(23, 2380325580)],[55,63,119,127]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,626520540544,0,4385643783808,[(55, 2856390696),(47, 2856390696),(31, 2856390696)],[63,127]⟩] (List.replicate 19 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,1428195348,0,8569172088,[(19, 2694084898527)],[83,87,91,95,119,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨19,952130232,0,6188846508,[(83, 2380325580),(23, 3320605439071)],[87,95,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨20,952130232,0,6188846508,[(83, 3661120470813),(27, 3320605439071)],[91,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨21,476065116,0,3332455812,[(91, 2856390696),(87, 2856390696),(31, 3947125979615)],[95,127]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨22,476065116,0,3332455812,[(87, 2856390696),(55, 3759123243264)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,0,0,0,[(119, 3332455812),(95, 3332455812),(63, 4385643783808)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,83,87,91,95,119]⟩
def initial : Sparse.Cells := [(23, 84, 24574737955150),(22, 15, 14177770863245),(21, 32, 15364609901056),(20, 7, 13322704822632),(19, 7, 4293161734965),(18, 2, 327507736790),(17, 37, -167393088233211),(16, 8, -20208371552704),(15, 11, -73950889376904),(14, 3, -24166918237968),(13, 18, -73339513759355),(12, 5, -10930071051139),(11, 5, -12642133848340),(10, 2, -5060662060264),(9, 8, -49810154720316),(8, 2, -12456347201007),(7, 3, -13196410583661),(6, 1, -4400231723235),(5, 3, -24172631019360),(4, 1, -8058971868468),(3, 2, -16117943736936),(2, 1, -8059923998700),(1, 1, -8059923998700),(0, 1, -8060400063816)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,36,[]⟩,⟨2,24,[]⟩,⟨3,16,[]⟩]
def batchB003 : List Choice := [⟨5,25,[13,18]⟩,⟨7,8,[]⟩,⟨9,5,[]⟩,⟨11,3,[]⟩,⟨13,12,[1]⟩,⟨15,4,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨39,2,[]⟩,⟨47,2,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨83,0,[]⟩,⟨87,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R00684

namespace NOTTKernel.R00684
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00684

namespace NOTTKernel.R00684
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00684

namespace NOTTKernel.R00684
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00684

namespace NOTTKernel.R00684
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00684

namespace NOTTKernel.R00684
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00684

namespace NOTTKernel.R00684
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R00684

namespace NOTTKernel.R00684
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,7,19],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00684
