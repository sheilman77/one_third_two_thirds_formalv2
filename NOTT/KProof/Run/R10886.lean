import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10886
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,1,3,3,11,1],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1221560646266985110637527,[],[[22844906510199115236936100000,4,2,3],[18829142838229343003056900000,3,4,5,4],[3989856378428577088000350000,7,5,6],[328461160885500000,24,6,1214711769170000,8602688867880647],[9784110138550158053610000000,1,0],[9784110138550158053610000000,1,1],[9784110138550158053610000000,1,2],[9784110138550158053610000000,1,3],[9784110138550158053610000000,1,4],[9784110138550158053610000000,1,5],[9784110138550158053610000000,1,6]]⟩
def wire : List Int := (([7,0,-19685545141394,29,0,0,1,3340994343182,0,0,1,1,1,4286243777045,0,1,0,-945249433863,3,2,1,4559261497026,0,1,1,-546035439962,5,2,1,2260589837565,0,1,1,4051307878960,7,3,1,2533607557546,0,2,5,-819053159943,3,6076961818440,11,3,1,6294978294212] ++ ([0,1,3,-5207150391558,15,4,1,4269324354732,0,2,11,8102615757920,7,-6942867188744,19,3,1,2856956905238,0,1,3,5106913775364,23,4,1,831302965758,0,2,19,8102615757920,7,6809218367152,27,4,1,4592673702424,0,2,19,-6942867188744,11,6809218367152,31,5,1,2567019762944,0,3] ++ [27,10128269697400,23,-8678583985930,15,8511522958940,43,4,1,3736013207601,0,1,11,10235860346444,47,5,1,1710359268121,0,2,43,10128269697400,15,12794825433055,59,5,1,2033708615813,0,2,43,8511522958940,27,12794825433055,63,6,1,8054676333,0,3,59,12153923636880,47,10213827550728,31,15353790519666,65,2])) ++ (([1,4278189100712,0,1,1,16109352666,67,3,1,4551206820693,0,2,65,-819053159943,3,24164028999,69,3,1,2252535161232,0,2,65,6076961818440,5,24164028999,71,4,1,2525552881213,0,3,69,-1092070879924,67,8102615757920,7,32218705332,75,4,1,6286923617879,0,2,67,-6942867188744,11,32218705332] ++ [79,5,1,4261269678399,0,3,75,10128269697400,71,-8678583985930,15,40273381665,83,4,1,2848902228905,0,2,67,6809218367152,19,32218705332,87,5,1,823248289425,0,3,83,10128269697400,71,8511522958940,23,40273381665,91,5,1,4584619026091,0,3,83,-8678583985930,75,8511522958940,27,40273381665,95,6]) ++ ([1,2558965086611,0,4,91,12153923636880,87,-10414300783116,79,10213827550728,31,48328057998,107,5,1,3727958531268,0,2,75,12794825433055,43,40273381665,111,6,1,1702304591788,0,3,107,12153923636880,79,15353790519666,47,48328057998,123,6,1,2025653939480,0,3,107,10213827550728,91,15353790519666,59,48328057998,127,7] ++ [1,0,0,4,123,14179577576360,111,11916132142516,95,17912755606277,63,56382734331])))
def view : Image := ⟨[0,1,3,5,7,11,15,19,23,27,31,43,47,59,63,65,67,69,71,75,79,83,87,91,95,107,111,123,127],29,127,-19685545141394,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3340994343182,0,15827812920373,[],[0,1,3,5,7,11,15,19,23,27,31,43,47,59,63,65,67,69,71,75,79,83,87,91,95,107,111,123,127]⟩] (HAppend.hAppend [⟨1,4286243777045,0,16773062354236,[(0, -945249433863)],[1,3,5,7,11,15,19,23,27,31,43,47,59,63,65,67,69,71,75,79,83,87,91,95,107,111,123,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨2,4559261497026,0,19617769453659,[(1, -546035439962)],[3,7,11,15,19,23,27,31,43,47,59,63,67,71,75,79,83,87,91,95,107,111,123,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨3,2260589837565,0,12721754475276,[(1, 4051307878960)],[5,7,15,23,31,47,63,69,71,79,87,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2533607557546,0,13540807635219,[(5, -819053159943),(3, 6076961818440)],[7,15,23,31,47,63,71,79,87,95,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨5,6294978294212,0,30634340328903,[(3, -5207150391558)],[11,15,27,31,43,47,59,63,75,79,91,95,107,111,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,4269324354732,0,23065035718114,[(11, 8102615757920),(7, -6942867188744)],[15,31,47,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,2856956905238,0,14834205025987,[(3, 5106913775364)],[19,23,27,31,59,63,83,87,91,95,123,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨8,831302965758,0,6731589268067,[(19, 8102615757920),(7, 6809218367152)],[23,31,63,87,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨9,4592673702424,0,25005131804266,[(19, -6942867188744),(11, 6809218367152)],[27,31,59,63,91,95,123,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨10,2567019762944,0,15410173253997,[(27, 10128269697400),(23, -8678583985930),(15, 8511522958940)],[31,63,95,127]⟩] (List.replicate 11 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,3736013207601,0,20398479982459,[(11, 10235860346444)],[43,47,59,63,107,111,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,1710359268121,0,10270210285059,[(43, 10128269697400),(15, 12794825433055)],[47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨13,2033708615813,0,12210306371211,[(43, 8511522958940),(27, 12794825433055)],[59,63,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,8054676333,0,56382734331,[(59, 12153923636880),(47, 10213827550728),(31, 15353790519666)],[63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨15,4278189100712,0,20994868720617,[(1, 16109352666)],[65,67,69,71,75,79,83,87,91,95,107,111,123,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,4551206820693,0,24112593540021,[(65, -819053159943),(3, 24164028999)],[67,71,75,79,83,87,91,95,107,111,123,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨17,2252535161232,0,14917906902177,[(65, 6076961818440),(5, 24164028999)],[69,71,79,87,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,2525552881213,0,16009977782101,[(69, -1092070879924),(67, 8102615757920),(7, 32218705332)],[71,79,87,95,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,6286923617879,0,36864881212451,[(67, -6942867188744),(11, 32218705332)],[75,79,91,95,107,111,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨20,4261269678399,0,27269922662182,[(75, 10128269697400),(71, -8678583985930),(15, 40273381665)],[79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,2848902228905,0,17626724520561,[(67, 6809218367152),(19, 32218705332)],[83,87,91,95,123,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨22,823248289425,0,7498454823161,[(83, 10128269697400),(71, 8511522958940),(23, 40273381665)],[87,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,4584619026091,0,29533368096026,[(83, -8678583985930),(75, 8511522958940),(27, 40273381665)],[91,95,123,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨24,2558965086611,0,17912755606277,[(91, 12153923636880),(87, -10414300783116),(79, 10213827550728),(31, 48328057998)],[95,127]⟩] (List.replicate 11 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,3727958531268,0,24070055779396,[(75, 12794825433055),(43, 40273381665)],[107,111,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,1702304591788,0,11916132142516,[(107, 12153923636880),(79, 15353790519666),(47, 48328057998)],[111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨27,2025653939480,0,14179577576360,[(107, 10213827550728),(91, 15353790519666),(59, 48328057998)],[123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨28,0,0,0,[(123, 14179577576360),(111, 11916132142516),(95, 17912755606277),(63, 56382734331)],[127]⟩]))))))).toArray,[0,1,3,5,7,11,15,19,23,27,31,43,47,59,63,65,67,69,71,75,79,83,87,91,95,107,111,123]⟩
def initial : Sparse.Cells := [(28, 90, 450620676761871),(27, 15, -92188891398987),(26, 20, -120941272486820),(25, 4, -60547270827190),(24, 40, -533488495503920),(23, 8, -170837747402524),(22, 12, -82370501305354),(21, 3, -45005665168973),(20, 12, -261147613532002),(19, 3, -82823900447687),(18, 6, -92092331326566),(17, 2, -31093046071449),(16, 2, -42586404368754),(15, 1, -20614685222591),(14, 15, 28867064389833),(13, 3, -24634491703507),(12, 4, -32300881143132),(11, 1, -16148120060333),(10, 8, -114344968034408),(9, 2, -42587545468224),(8, 3, -26847271800650),(7, 1, -16069916239855),(6, 3, -64665507079364),(5, 1, -26383980406777),(4, 2, -32498408053019),(3, 1, -16579486696297),(2, 1, -21176830015219),(1, 1, -20630794575257),(0, 1, -19685545141394)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,3,[]⟩,⟨1,2,[]⟩,⟨3,0,[]⟩,⟨5,3,[]⟩,⟨7,2,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨19,2,[]⟩,⟨23,1,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨65,0,[]⟩,⟨67,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨83,0,[]⟩,⟨87,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨123,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10886

namespace NOTTKernel.R10886
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10886

namespace NOTTKernel.R10886
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10886

namespace NOTTKernel.R10886
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10886

namespace NOTTKernel.R10886
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10886

namespace NOTTKernel.R10886
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10886

namespace NOTTKernel.R10886
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,1,3,3,11,1],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10886
