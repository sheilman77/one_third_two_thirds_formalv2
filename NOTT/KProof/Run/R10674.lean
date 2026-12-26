import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10674
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,127,63],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002031519115,[],[[759761524879900000,0,4,5],[8677957426140000,7,4,5],[6667932659740000,7,7,8],[4338978713070000000,32,8,200,1849,9245,3],[2257243460000000,1,0],[2257243460000000,1,1],[2257243460000000,1,2],[2257243460000000,1,3],[2257243460000000,1,4],[2257243460000000,1,5],[2257243460000000,1,6],[2257243460000000,1,7],[2257243460000000,1,8]]⟩
def wire : List Int := ([9,7,-10059767992347,16,0,0,0,869827261726,0,0,1,1,0,869601537380,0,1,0,225724346,2,1,0,869601537380,0,1,0,225724346,3,2,1,869375813034,0,2,2,451448692,1,451448692,5,2,1,869375813034,0,1,1,451448692,7,3,1,869150088688] ++ ([0,2,5,677173038,3,677173038,15,4,1,1084614996169,0,1,7,-861859629924,31,5,1,902897383,0,1,15,5418560493930,47,5,1,1952185014437,0,1,15,3259765157459,63,6,1,1034204381909,0,2,47,5507883795168,31,-6199808907156,95,6,1,677173037,0,1,31,1354346076] ++ [127,7,1,1033978657563,0,2,95,-7233110391682,63,1580070422,255,8,1,201228200986,0,1,127,6662003652616,319,7,1,832976180923,0,1,63,1408597406902,383,8,1,832750456577,0,2,319,1805794768,127,1609825607888,511,9,1,0,0,2,383,7494754109193,255,1811053808874]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,255,319,383,511],16,511,-10059767992347,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,869827261726,0,5799356625966,[],[0,1,2,3,5,7,15,31,47,63,95,127,255,319,383,511]⟩] (HAppend.hAppend [⟨1,869601537380,0,5799130901620,[(0, 225724346)],[1,3,5,7,15,31,47,63,95,127,255,319,383,511]⟩] [⟨2,869601537380,0,5799130901620,[(0, 225724346)],[2,3,7,15,31,47,63,95,127,255,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,869375813034,0,5798679452928,[(2, 451448692),(1, 451448692)],[3,7,15,31,47,63,95,127,255,319,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,869375813034,0,5798679452928,[(1, 451448692)],[5,7,15,31,47,63,95,127,255,319,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,869150088688,0,5798002279890,[(5, 677173038),(3, 677173038)],[7,15,31,47,63,95,127,255,319,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,1084614996169,0,6659861909814,[(7, -861859629924)],[15,31,47,63,95,127,255,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,902897383,0,1241301415884,[(15, 5418560493930)],[31,63,95,127,255,319,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,1952185014437,0,13982521327080,[(15, 3259765157459)],[47,63,127,255,319,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,1034204381909,0,8474637531912,[(47, 5507883795168),(31, -6199808907156)],[63,127,255,319,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,677173037,0,1239947069808,[(31, 1354346076)],[95,127,255,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨11,1033978657563,0,8473057461490,[(95, -7233110391682),(63, 1580070422)],[127,255,383,511]⟩] (List.replicate 127 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,201228200986,0,1811053808874,[(127, 6662003652616)],[255,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,832976180923,0,7496559903961,[(63, 1408597406902)],[319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,832750456577,0,7494754109193,[(319, 1805794768),(127, 1609825607888)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨15,0,0,0,[(383, 7494754109193),(255, 1811053808874)],[511]⟩])))))).toArray,[3,5,7,15,31,47,63,95,127,255,319,383]⟩
def initial : Sparse.Cells := [(15, 24, 10560512233254),(14, 15, -98364952458003),(13, 6, -33110853597555),(12, 9, -19795331226504),(11, 9, -79753364100048),(10, 3, -16501075308567),(9, 6, -41562438038967),(8, 3, -22981524356208),(7, 3, -16505138346795),(6, 3, -32760819828585),(5, 3, -30175240938813),(4, 1, -10059090819309),(3, 2, -20118181638618),(2, 1, -10059542268001),(1, 1, -10059542268001),(0, 1, -10059767992347)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,51,[]⟩]
def batchB001 : List Choice := [⟨5,47,[]⟩,⟨7,27,[]⟩,⟨15,13,[]⟩]
def batchB004 : List Choice := [⟨31,22,[1,11,14,17,20,21]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,9,[1,4,7,8]⟩,⟨127,0,[]⟩,⟨255,1,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB004))⟩
end NOTTKernel.R10674

namespace NOTTKernel.R10674
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10674

namespace NOTTKernel.R10674
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10674

namespace NOTTKernel.R10674
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10674

namespace NOTTKernel.R10674
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10674

namespace NOTTKernel.R10674
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10674

namespace NOTTKernel.R10674
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10674

namespace NOTTKernel.R10674
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB004))
end NOTTKernel.R10674

namespace NOTTKernel.R10674
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,127,63],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10674
