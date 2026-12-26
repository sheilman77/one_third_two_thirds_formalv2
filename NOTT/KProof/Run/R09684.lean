import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09684
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,63,127,47],7)
def packet : Insertion.Rows.Replay.Packet := ⟨37130940000000000,371419781084278555860,[1,1,1,2,1,3,2,5,1,4,9,5,14,14,14,5,19,33,47],[[3152340016850839122000000,0,4,5],[10450659866851940274000000,15],[117170367106059174600000,7,7,8],[145491671153646140400000000,32,8,100,997,9970,5],[122645649157138800000000,1,0],[122645649157138800000000,1,1],[122645649157138800000000,1,2],[122645649157138800000000,1,3],[122645649157138800000000,1,4],[122645649157138800000000,1,5],[122645649157138800000000,1,6],[122645649157138800000000,1,7],[122645649157138800000000,1,8],[1,33,5,0,313519796005558208220000000000],[1,34,5,1,313519796005558208220000000000],[1,33,7,0,313519796005558208220000000000],[1,34,7,1,104506598668519402740000000000],[1,33,15,0,313519796005558208220000000000],[1,34,15,1,62703959201111641644000000000],[1,33,21,0,313519796005558208220000000000],[1,34,21,1,313519796005558208220000000000],[1,33,23,0,627039592011116416440000000000],[1,34,23,1,156759898002779104110000000000],[1,33,31,0,940559388016674624660000000000],[1,34,31,1,104506598668519402740000000000],[1,33,47,0,313519796005558208220000000000],[1,34,47,1,62703959201111641644000000000],[1,33,63,0,1254079184022232832880000000000],[1,34,63,1,89577084573016630920000000000],[1,33,127,0,1254079184022232832880000000000],[1,34,127,1,89577084573016630920000000000],[1,33,255,0,1254079184022232832880000000000],[1,34,255,1,89577084573016630920000000000],[1,33,303,0,313519796005558208220000000000],[1,34,303,1,62703959201111641644000000000],[1,33,319,0,1567598980027791041100000000000],[1,34,319,1,82505209475146896900000000000],[1,33,383,0,2821678164050023873980000000000],[1,34,383,1,85505398910606784060000000000],[1,33,511,0,4075757348072256706860000000000],[1,34,511,1,86718241448345887380000000000]]⟩
def wire : List Int := (([9,7,-1229586570263,19,0,0,0,394806816083,0,0,1,1,0,394476510281,0,1,0,330305802,2,1,0,394476510281,0,1,0,330305802,3,2,1,394146204479,0,2,2,660611604,1,660611604,5,2,1,394146204479,-8443626689913,1,1,660611604,7,3,1,393815898677] ++ [-2814542229971,2,5,990917406,3,990917406,11,3,1,393815898677,0,1,3,990917406,15,4,1,393485592875,-1688725337983,2,11,1321223208,7,1321223208,21,3,1,393815898677,-8443626689913,1,5,990917406,23,4,1,393485592875,-4221813344957,2,21,1321223208,7,1321223208,31,5,1,393155287073,-2814542229971,2]) ++ ([23,1651529010,15,1651529010,47,5,1,471587706894,-1688725337983,1,15,458468749268,63,6,1,471257401092,-2412464768547,2,47,1981834812,31,-468612684114,127,7,1,470927095290,-2412464768547,1,63,2312140614,255,8,1,76604442809,-2412464768547,1,127,3154581219848,303,6,1,394983264085,-1688725337983,1,47,459626656854,319,7] ++ [1,394652958283,-2222007023662,2,303,2312140614,63,536231099663,383,8,1,394322652481,-2302807279068,2,319,2642446416,127,612835542472,511,9,1,0,-2335471212104,2,383,3548903872329,255,689439985281]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,127,255,303,319,383,511],19,511,-1229586570263,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,394806816083,0,3382675248659,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,127,255,303,319,383,511]⟩] [⟨1,394476510281,0,3382344942857,[(0, 330305802)],[1,3,5,7,11,15,21,23,31,47,63,127,255,303,319,383,511]⟩]) (HAppend.hAppend [⟨2,394476510281,0,3382344942857,[(0, 330305802)],[2,3,7,11,15,23,31,47,63,127,255,303,319,383,511]⟩] [⟨3,394146204479,0,3381684331253,[(2, 660611604),(1, 660611604)],[3,7,11,15,23,31,47,63,127,255,303,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,394146204479,-8443626689913,3381684331253,[(1, 660611604)],[5,7,15,21,23,31,47,63,127,255,303,319,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,393815898677,-2814542229971,3380693413847,[(5, 990917406),(3, 990917406)],[7,15,23,31,47,63,127,255,303,319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,393815898677,0,3380693413847,[(3, 990917406)],[11,15,31,47,63,127,255,303,319,383,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,393485592875,-1688725337983,3379372190639,[(11, 1321223208),(7, 1321223208)],[15,31,47,63,127,255,303,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,393815898677,-8443626689913,3380693413847,[(5, 990917406)],[21,23,31,63,127,255,319,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,393485592875,-4221813344957,3379372190639,[(21, 1321223208),(7, 1321223208)],[23,31,63,127,255,319,383,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,393155287073,-2814542229971,3377720661629,[(23, 1651529010),(15, 1651529010)],[31,63,127,255,319,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,471587706894,-1688725337983,3848315180555,[(15, 458468749268)],[47,63,127,255,303,319,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,471257401092,-2412464768547,3846333345743,[(47, 1981834812),(31, -468612684114)],[63,127,255,319,383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨13,470927095290,-2412464768547,3844021205129,[(63, 2312140614)],[127,255,383,511]⟩] (List.replicate 127 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,76604442809,-2412464768547,689439985281,[(127, 3154581219848)],[255,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨15,394983264085,-1688725337983,3553858459359,[(47, 459626656854)],[303,319,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,394652958283,-2222007023662,3551546318745,[(303, 2312140614),(63, 536231099663)],[319,383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨17,394322652481,-2302807279068,3548903872329,[(319, 2642446416),(127, 612835542472)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨18,0,-2335471212104,0,[(383, 3548903872329),(255, 689439985281)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,127,255,303,319,383]⟩
def initial : Sparse.Cells := [(18, 47, 18630377330412),(17, 33, -99489243890265),(16, 19, -55308644528769),(15, 5, -9984567220520),(14, 14, -8646366360128),(13, 14, -52810503438000),(12, 14, -52842873406596),(11, 5, -12282700504790),(10, 9, -36352567918836),(9, 4, -21792387428800),(8, 1, -9671231425364),(7, 5, -14575044251130),(6, 2, -2455209470902),(5, 3, -12126440896266),(4, 1, -9672222342770),(3, 2, -2457191305714),(2, 1, -1229256264461),(1, 1, -1229256264461),(0, 1, -1229586570263)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,3,[]⟩,⟨5,55,[]⟩,⟨7,4,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,19,[]⟩,⟨23,5,[]⟩,⟨31,1,[]⟩,⟨47,0,[]⟩]
def batchB009 : List Choice := [⟨63,0,[]⟩,⟨127,0,[]⟩,⟨255,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB009)⟩
end NOTTKernel.R09684

namespace NOTTKernel.R09684
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09684

namespace NOTTKernel.R09684
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09684

namespace NOTTKernel.R09684
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09684

namespace NOTTKernel.R09684
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09684

namespace NOTTKernel.R09684
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09684

namespace NOTTKernel.R09684
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB009)
end NOTTKernel.R09684

namespace NOTTKernel.R09684
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,63,127,47],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09684
