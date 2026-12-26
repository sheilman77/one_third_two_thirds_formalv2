import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10640
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,47,63],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007790626044,[],[[684900546064000000,0,4,5],[11435507903800000,7,4,5],[86389295860000000,4,7,8],[5717753951900000000,32,8,200,1849,9245,3],[8656251160000000,1,0],[8656251160000000,1,1],[8656251160000000,1,2],[8656251160000000,1,3],[8656251160000000,1,4],[8656251160000000,1,5],[8656251160000000,1,6],[8656251160000000,1,7],[8656251160000000,1,8]]⟩
def wire : List Int := (([9,7,-12190246653512,19,0,0,0,1151341416421,0,0,1,1,0,1150475791305,0,1,0,865625116,2,1,0,1150475791305,0,1,0,865625116,3,2,1,1149610166189,0,2,2,1731250232,1,1731250232,5,2,1,1149610166189,0,1,1,1731250232,7,3,1,1148744541073] ++ [0,2,5,2596875348,3,2596875348,15,4,1,1432108464906,0,1,7,-1133455695332,31,5,1,3462500462,0,1,15,7143229822220,47,5,1,2637685037557,0,1,15,821122597385,63,6,1,1271930480500,0,2,47,8194527342342,31,-7610807880228,95,6,1,2596875346,0,1,31,5193750696]) ++ ([127,7,1,1271064855384,0,2,95,-8879275860266,63,6059375812,175,6,1,1710035046455,0,1,47,5565899946612,191,7,1,344280489398,0,2,175,9560281899399,63,6493549937714,255,8,1,343414864282,0,2,191,6925000928,127,7421199928816,319,7,1,928515616218,0,1,63,2403904049974,383,8] ++ [1,927649991102,0,2,319,6925000928,127,2747318914256,447,8,1,865625116,0,2,319,7421199928816,191,2747318914256,511,9,1,0,0,3,447,7790626044,383,8348849919918,255,3090733778538]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,175,191,255,319,383,447,511],19,511,-12190246653512,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1151341416421,0,7652819475368,[],[0,1,2,3,5,7,15,31,47,63,95,127,175,191,255,319,383,447,511]⟩] [⟨1,1150475791305,0,7651953850252,[(0, 865625116)],[1,3,5,7,15,31,47,63,95,127,175,191,255,319,383,447,511]⟩]) (HAppend.hAppend [⟨2,1150475791305,0,7651953850252,[(0, 865625116)],[2,3,7,15,31,47,63,95,127,175,191,255,319,383,447,511]⟩] [⟨3,1149610166189,0,7650222600020,[(2, 1731250232),(1, 1731250232)],[3,7,15,31,47,63,95,127,175,191,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1149610166189,0,7650222600020,[(1, 1731250232)],[5,7,15,31,47,63,95,127,175,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,1148744541073,0,7647625724672,[(5, 2596875348),(3, 2596875348)],[7,15,31,47,63,95,127,175,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,1432108464906,0,8781081420004,[(7, -1133455695332)],[15,31,47,63,95,127,175,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,3462500462,0,1637851597784,[(15, 7143229822220)],[31,63,95,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,2637685037557,0,17443186820356,[(15, 821122597385)],[47,63,127,175,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,1271930480500,0,9248659478014,[(47, 8194527342342),(31, -7610807880228)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,2596875346,0,1632657847088,[(31, 5193750696)],[95,127,255,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨11,1271064855384,0,10511933707354,[(95, -8879275860266),(63, 6059375812)],[127,255,383,511]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,1710035046455,0,12315391439699,[(47, 5565899946612)],[175,191,255,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,344280489398,0,2755109540300,[(175, 9560281899399),(63, 6493549937714)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,343414864282,0,3090733778538,[(191, 6925000928),(127, 7421199928816)],[255,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨15,928515616218,0,7428990554860,[(63, 2403904049974)],[319,383,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,927649991102,0,8348849919918,[(319, 6925000928),(127, 2747318914256)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨17,865625116,0,7790626044,[(319, 7421199928816),(191, 2747318914256)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨18,0,0,0,[(447, 7790626044),(383, 8348849919918),(255, 3090733778538)],[511]⟩]))))))).toArray,[3,5,7,15,31,47,63,95,127,175,191,255,319,383,447]⟩
def initial : Sparse.Cells := [(18, 48, 48574185063996),(17, 15, 21990509375610),(16, 15, -114454553755368),(15, 6, -39843411643887),(14, 18, -39944586759360),(13, 9, -7419148781703),(12, 3, -20794458162453),(11, 9, -99378562345353),(10, 3, -18510255075696),(9, 6, -54266835943731),(8, 3, -37492158002289),(7, 3, -18525836327784),(6, 3, -39955525794444),(5, 3, -36555158708448),(4, 1, -12187649778164),(3, 2, -24375299556328),(2, 1, -12189381028396),(1, 1, -12189381028396),(0, 1, -12190246653512)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,48,[]⟩]
def batchB001 : List Choice := [⟨5,48,[]⟩,⟨7,28,[]⟩,⟨15,14,[]⟩]
def batchB004 : List Choice := [⟨31,9,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,2,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB004))⟩
end NOTTKernel.R10640

namespace NOTTKernel.R10640
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10640

namespace NOTTKernel.R10640
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10640

namespace NOTTKernel.R10640
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10640

namespace NOTTKernel.R10640
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10640

namespace NOTTKernel.R10640
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10640

namespace NOTTKernel.R10640
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10640

namespace NOTTKernel.R10640
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB004))
end NOTTKernel.R10640

namespace NOTTKernel.R10640
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,47,63],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10640
