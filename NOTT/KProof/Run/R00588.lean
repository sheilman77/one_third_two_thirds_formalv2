import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00588
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,2,43],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10087433289776,[],[[39987037063040000,7,4,5],[2188990335456000000000,5,5,6],[1001296293696000,12,2,5],[140550483227200000000,25,6,20,157],[124904699680000000,1,0],[124904699680000000,1,1],[124904699680000000,1,2],[124904699680000000,1,3],[124904699680000000,1,4],[124904699680000000,1,5],[124904699680000000,1,6]]⟩
def wire : List Int := (([7,4,-18944676639030,27,0,0,0,2898442954319,0,0,1,1,1,2885952484351,0,1,0,12490469968,2,1,1,6068820626009,0,1,0,-3170377671690,3,2,1,6056330156041,0,2,2,24980939936,1,-6340755343380,5,2,1,1872165720687,0,1,1,2027573527328,7,3,1,5042543392377] ++ ([0,2,5,-9511133015070,3,3041360290992,9,2,1,2873462014383,0,1,1,24980939936,11,3,1,6043839686073,0,2,9,-9511133015070,3,37471409904,13,3,1,1859675250719,0,2,9,3041360290992,5,37471409904,15,4,1,5030052922409,0,3,13,-12681510686760,11,4055147054656,7,49961879872,19,3] ++ [1,1051258173568,0,1,3,15015215947419,23,4,1,37471409904,0,2,19,4055147054656,7,20020287929892,27,4,1,1038767703600,0,2,19,49961879872,11,20020287929892,31,5,1,24980939936,0,3,27,5068933818320,23,62452349840,15,25025359912365,34,2,1,6678349485129,0,1,2,-1219057718240,35,3])) ++ ([1,6665859015161,0,2,34,37471409904,3,-1828586577360,39,4,1,5652072251497,0,2,35,4055147054656,7,-2438115436480,43,4,1,6653368545193,0,2,35,49961879872,11,-2438115436480,47,5,1,5639581781529,0,3,43,5068933818320,39,62452349840,15,-3047644295600,51,4,1,1660787032688,0,2,35,20020287929892] ++ ([19,-2438115436480,55,5,1,647000269024,0,3,51,5068933818320,39,25025359912365,23,-3047644295600,59,5,1,1648296562720,0,3,51,62452349840,43,25025359912365,27,-3047644295600,63,6,1,634509799056,0,4,59,6082720581984,55,74942819808,47,30030431894838,31,-3657173154720,107,5,1,6018858746137,0,1,43,3172548995280] ++ [111,6,1,5005071982473,0,2,107,6082720581984,47,3807058794336,123,6,1,1013786763664,0,2,107,30030431894838,59,3807058794336,127,7,1,0,0,3,123,7096507345648,111,35035503877311,63,4441568593392])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,34,35,39,43,47,51,55,59,63,107,111,123,127],27,127,-18944676639030,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2898442954319,0,13396066700630,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,34,35,39,43,47,51,55,59,63,107,111,123,127]⟩] (HAppend.hAppend [⟨1,2885952484351,0,13383576230662,[(0, 12490469968)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,107,111,123,127]⟩] [⟨2,6068820626009,0,19942191730523,[(0, -3170377671690)],[2,3,7,11,15,19,23,27,31,34,35,39,43,47,51,55,59,63,107,111,123,127]⟩])) (HAppend.hAppend [⟨3,6056330156041,0,19917210790587,[(2, 24980939936),(1, -6340755343380)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,107,111,123,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1872165720687,0,11356002703334,[(1, 2027573527328)],[5,7,13,15,23,31,39,47,55,63,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5042543392377,0,20867135718404,[(5, -9511133015070),(3, 3041360290992)],[7,15,23,31,39,47,55,63,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,2873462014383,0,16169604955269,[(1, 24980939936)],[9,11,13,15,27,31,43,47,59,63,107,111,123,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,6043839686073,0,25873617186884,[(9, -9511133015070),(3, 37471409904)],[11,15,27,31,43,47,59,63,107,111,123,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1859675250719,0,13128244664277,[(9, 3041360290992),(5, 37471409904)],[13,15,31,47,63,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,5030052922409,0,25809755351037,[(13, -12681510686760),(11, 4055147054656),(7, 49961879872)],[15,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,1051258173568,0,4901994843168,[(3, 15015215947419)],[19,23,27,31,51,55,59,63,123,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨11,37471409904,0,846847788512,[(19, 4055147054656),(7, 20020287929892)],[23,31,55,63,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,1038767703600,0,5853329256992,[(19, 49961879872),(11, 20020287929892)],[27,31,59,63,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,24980939936,0,784395438672,[(27, 5068933818320),(23, 62452349840),(15, 25025359912365)],[31,63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨14,6678349485129,0,29643204571316,[(2, -1219057718240)],[34,35,39,43,47,51,55,59,63,107,111,123,127]⟩] [⟨15,6665859015161,0,29605733161412,[(34, 37471409904),(3, -1828586577360)],[35,39,43,47,51,55,59,63,107,111,123,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,5652072251497,0,29541871325565,[(35, 4055147054656),(7, -2438115436480)],[39,47,55,63,111,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,6653368545193,0,35549649087741,[(35, 49961879872),(11, -2438115436480)],[43,47,59,63,107,111,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,5639581781529,0,34472000488230,[(43, 5068933818320),(39, 62452349840),(15, -3047644295600)],[47,63,111,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,1660787032688,0,9585445231520,[(35, 20020287929892),(19, -2438115436480)],[51,55,59,63,123,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,647000269024,0,4516511413200,[(51, 5068933818320),(39, 25025359912365),(23, -3047644295600)],[55,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,1648296562720,0,10524289175376,[(51, 62452349840),(43, 25025359912365),(27, -3047644295600)],[59,63,123,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨22,634509799056,0,4441568593392,[(59, 6082720581984),(55, 74942819808),(47, 30030431894838),(31, -3657173154720)],[63,127]⟩] (List.replicate 43 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,6018858746137,0,37126939240486,[(43, 3172548995280)],[107,111,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨24,5005071982473,0,35035503877311,[(107, 6082720581984),(47, 3807058794336)],[111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨25,1013786763664,0,7096507345648,[(107, 30030431894838),(59, 3807058794336)],[123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,0,0,0,[(123, 7096507345648),(111, 35035503877311),(63, 4441568593392)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,19,23,27,31,34,35,39,43,47,51,55,59,63,107,111,123]⟩
def initial : Sparse.Cells := [(26, 118, 908542165273712),(25, 22, 11638642051338),(24, 26, -502640348040496),(23, 6, -138152405662760),(22, 70, 21587807311088),(21, 16, -91304484364306),(20, 16, -30225410448850),(19, 5, -36464778728674),(18, 20, -477125441756360),(17, 6, -157187699634440),(16, 6, -137161773760520),(15, 3, -74316828657002),(14, 1, -23334112028960),(13, 18, -13058991659868),(12, 5, -32878205746582),(11, 5, -16857465047446),(10, 2, -17332582988388),(9, 8, -189183131005560),(8, 2, -32732986169964),(7, 3, -75706410307614),(6, 1, -18907205229126),(5, 3, -67696039958046),(4, 1, -16904612641734),(3, 2, -47363014883226),(2, 1, -22115054310720),(1, 1, -18932186169062),(0, 1, -18944676639030)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,6,[]⟩,⟨2,0,[]⟩,⟨3,2,[]⟩,⟨5,6,[]⟩,⟨7,4,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨19,12,[]⟩,⟨23,4,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨123,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00588

namespace NOTTKernel.R00588
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00588

namespace NOTTKernel.R00588
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00588

namespace NOTTKernel.R00588
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00588

namespace NOTTKernel.R00588
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00588

namespace NOTTKernel.R00588
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00588

namespace NOTTKernel.R00588
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,2,43],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00588
