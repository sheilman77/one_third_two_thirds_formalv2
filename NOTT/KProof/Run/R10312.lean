import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10312
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,47,175],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10028622655566,[],[[285325839349100000,4,4,5],[225159885246900000,4,6,7],[505257330080000000000,5,5,7],[21949427119795000000,32,8,200,1849,9245,3],[31802950630000000,1,0],[31802950630000000,1,1],[31802950630000000,1,2],[31802950630000000,1,3],[31802950630000000,1,4],[31802950630000000,1,5],[31802950630000000,1,6],[31802950630000000,1,7],[31802950630000000,1,8]]⟩
def wire : List Int := (([9,7,-38781251860982,23,0,0,0,4418508079522,0,0,1,1,0,4415327784459,0,1,0,3180295063,2,1,0,4415327784459,0,1,0,3180295063,3,2,1,4412147489396,0,2,2,6360590126,1,6360590126,5,2,1,4412147489396,0,1,1,6360590126,7,3,1,4616684405380] ++ [0,2,5,-613610747952,3,-613610747952,15,4,1,5490395047904,0,1,7,-3494842570096,23,4,1,1552528505780,0,1,7,12256623598400,31,5,1,2426239148304,0,2,23,-4368553212620,15,15320779498000,47,5,1,7286157671586,0,1,15,-8978813118410,63,6,1,4222001771986,0,2,47,18384935397600]) ++ ([31,-10774575742092,79,5,1,3071699503913,0,1,15,12093477719955,95,6,1,7543604313,0,2,79,18384935397600,31,14512173263946,111,6,1,4867462127595,0,2,79,-10774575742092,47,14512173263946,127,7,1,1803306227995,0,3,111,21449091297200,95,-12570338365774,63,16930868807937,175,6,1,9875917162613,0,1] ++ ([47,-15538556946162,191,7,1,6811761263013,0,2,175,21449091297200,63,-18128316437189,239,7,1,7457221618622,0,2,175,16930868807937,111,-18128316437189,255,8,1,4393065719022,0,3,239,24513247196800,191,19349564351928,127,-20718075928216,431,7,1,5482851443591,0,1,175,30751460033154,447,8,1,2418695543991,0,2] ++ [431,24513247196800,191,35144525752176,495,8,1,3064155899600,0,2,431,19349564351928,239,35144525752176,511,9,1,0,0,3,495,27577403096400,447,21768259895919,255,39537591471198])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,431,447,495,511],23,511,-38781251860982,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4418508079522,0,28045350964171,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,431,447,495,511]⟩] [⟨1,4415327784459,0,28042170669108,[(0, 3180295063)],[1,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,431,447,495,511]⟩]) (HAppend.hAppend [⟨2,4415327784459,0,28042170669108,[(0, 3180295063)],[2,3,7,15,23,31,47,63,79,95,111,127,175,191,239,255,431,447,495,511]⟩] (HAppend.hAppend [⟨3,4412147489396,0,28035810078982,[(2, 6360590126),(1, 6360590126)],[3,7,15,23,31,47,63,79,95,111,127,175,191,239,255,431,447,495,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4412147489396,0,28035810078982,[(1, 6360590126)],[5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,431,447,495,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,4616684405380,0,28649420826934,[(5, -613610747952),(3, -613610747952)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255,431,447,495,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5490395047904,0,36082129939154,[(7, -3494842570096)],[15,31,47,63,79,95,111,127,175,191,239,255,431,447,495,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,1552528505780,0,16392797228534,[(7, 12256623598400)],[23,31,63,95,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,2426239148304,0,20761350441154,[(23, -4368553212620),(15, 15320779498000)],[31,63,95,127,191,255,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,7286157671586,0,54135319748519,[(15, -8978813118410)],[47,63,111,127,175,191,239,255,431,447,495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,4222001771986,0,35750384350919,[(47, 18384935397600),(31, -10774575742092)],[63,127,191,255,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,3071699503913,0,24634112574808,[(15, 12093477719955)],[79,95,111,127,239,255,495,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,7543604313,0,6249177177208,[(79, 18384935397600),(31, 14512173263946)],[95,127,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,4867462127595,0,40268606840182,[(79, -10774575742092),(47, 14512173263946)],[111,127,239,255,495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,1803306227995,0,18819515542982,[(111, 21449091297200),(95, -12570338365774),(63, 16930868807937)],[127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨15,9875917162613,0,77032967125873,[(47, -15538556946162)],[175,191,239,255,431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,6811761263013,0,56912785648095,[(175, 21449091297200),(63, -18128316437189)],[191,255,447,511]⟩] (List.replicate 47 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,7457221618622,0,62721928848576,[(175, 16930868807937),(111, -18128316437189)],[239,255,495,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,4393065719022,0,39537591471198,[(239, 24513247196800),(191, 19349564351928),(127, -20718075928216)],[255,511]⟩] (HAppend.hAppend (List.replicate 175 (default : Site)) [⟨19,5482851443591,0,46281507092719,[(175, 30751460033154)],[431,447,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,2418695543991,0,21768259895919,[(431, 24513247196800),(191, 35144525752176)],[447,511]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend [⟨21,3064155899600,0,27577403096400,[(431, 19349564351928),(239, 35144525752176)],[495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,0,0,0,[(495, 27577403096400),(447, 21768259895919),(255, 39537591471198)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,431,447,495]⟩
def initial : Sparse.Cells := [(22, 72, 223377545764920),(21, 12, -232482892817820),(20, 15, -257903838375528),(19, 3, -109938222975777),(18, 45, -1722880074841227),(17, 9, -496894094667411),(16, 12, -643239666016263),(15, 3, -202192603075239),(14, 24, -538326488874705),(13, 6, -236724199392849),(12, 9, -127302122346600),(11, 3, -92360059721658),(10, 9, -342239488897923),(9, 3, -155576932236753),(8, 6, -177169908401418),(7, 3, -81386094376035),(6, 3, -128640492881523),(5, 3, -118155965171235),(4, 1, -38771710975793),(3, 2, -77543421951586),(2, 1, -38778071565919),(1, 1, -38778071565919),(0, 1, -38781251860982)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,25,[]⟩,⟨5,29,[]⟩,⟨7,21,[]⟩,⟨15,6,[]⟩]
def batchB004 : List Choice := [⟨23,16,[]⟩,⟨31,8,[]⟩,⟨47,0,[]⟩,⟨63,2,[]⟩,⟨79,4,[]⟩,⟨95,4,[]⟩,⟨111,2,[]⟩,⟨127,1,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨495,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R10312

namespace NOTTKernel.R10312
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10312

namespace NOTTKernel.R10312
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10312

namespace NOTTKernel.R10312
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10312

namespace NOTTKernel.R10312
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10312

namespace NOTTKernel.R10312
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10312

namespace NOTTKernel.R10312
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R10312

namespace NOTTKernel.R10312
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,47,175],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10312
