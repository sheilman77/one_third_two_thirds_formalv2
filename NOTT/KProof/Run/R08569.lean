import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08569
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,5,111],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10036307690128,[],[[205104812919400000,4,4,5],[412611049613600000,4,5,6],[20796008282070000000,1,7],[1747779007729000000000,5,6,7],[45384612660000000,1,0],[45384612660000000,1,1],[45384612660000000,1,2],[45384612660000000,1,3],[45384612660000000,1,4],[45384612660000000,1,5],[45384612660000000,1,6]]⟩
def wire : List Int := (([8,7,-17233049839364,24,0,0,0,2111370057066,0,0,1,1,0,2106831595800,0,1,0,4538461266,2,1,0,2106831595800,0,1,0,4538461266,3,2,1,2102293134534,0,2,2,9076922532,1,9076922532,5,2,1,4299769290188,0,1,1,-4385875388776,7,3,1,4295230828922] ++ [0,2,5,13615383798,3,-6578813083164,11,3,1,2547451821193,0,1,3,-1335476059977,15,4,1,4740389515581,0,2,11,-8771750777552,7,-1780634746636,21,3,1,2094866395923,0,1,5,6614708682795,23,4,1,2090327934657,0,2,21,18153845064,7,8819611577060,31,5,1,2535486621316,0,2]) ++ ([23,-2225793433295,15,11024514471325,43,4,1,18153845061,0,1,11,10117191904528,47,5,1,2211091539449,0,2,43,-10964688471940,15,12646489880660,63,6,1,6188645184,0,2,47,13229417365590,31,15175787856792,69,3,1,4625402465482,0,1,5,-976899525882,71,4,1,4620864004216,0,2,69,18153845064] ++ ([7,-1302532701176,79,5,1,5066022690875,0,2,71,-2225793433295,15,-1628165876470,85,4,1,2420499571217,0,2,69,8819611577060,21,-1302532701176,87,5,1,2415961109951,0,3,85,22692306330,71,11024514471325,23,-1628165876470,95,6,1,2861119796610,0,3,87,-2670952119954,79,13229417365590,31,-1953799051764,111,6] ++ [1,2536724714743,0,2,79,15175787856792,47,-1953799051764,127,7,1,331821820478,0,3,111,15434320259855,95,17705085832924,63,-2279432227058,239,7,1,2204902894265,0,1,111,2322752743346,255,8,1,0,0,2,239,17639223154120,127,2654574563824])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,239,255],24,255,-17233049839364,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2111370057066,0,11435202458765,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,239,255]⟩] [⟨1,2106831595800,0,11430663997499,[(0, 4538461266)],[1,3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,239,255]⟩]) (HAppend.hAppend [⟨2,2106831595800,0,11430663997499,[(0, 4538461266)],[2,3,7,11,15,23,31,43,47,63,71,79,87,95,111,127,239,255]⟩] (HAppend.hAppend [⟨3,2102293134534,0,11421587074967,[(2, 9076922532),(1, 9076922532)],[3,7,11,15,23,31,43,47,63,71,79,87,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4299769290188,0,19957999288122,[(1, -4385875388776)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4295230828922,0,22144748337323,[(5, 13615383798),(3, -6578813083164)],[7,15,23,31,47,63,71,79,87,95,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,2547451821193,0,12757063134944,[(3, -1335476059977)],[11,15,31,43,47,63,79,95,111,127,239,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,4740389515581,0,26251049583016,[(11, -8771750777552),(7, -1780634746636)],[15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,2094866395923,0,13343290605327,[(5, 6614708682795)],[21,23,31,63,85,87,95,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2090327934657,0,13325136760263,[(21, 18153845064),(7, 8819611577060)],[23,31,63,87,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,2535486621316,0,15550930193558,[(23, -2225793433295),(15, 11024514471325)],[31,63,95,127,255]⟩] (List.replicate 11 (default : Site)))) (HAppend.hAppend [⟨11,18153845061,0,2639871230416,[(11, 10117191904528)],[43,47,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,2211091539449,0,13604559702356,[(43, -10964688471940),(15, 12646489880660)],[47,63,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,6188645184,0,375142336766,[(47, 13229417365590),(31, 15175787856792)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,4625402465482,0,26531012160184,[(5, -976899525882)],[69,71,79,85,87,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,4620864004216,0,28713222748119,[(69, 18153845064),(7, -1302532701176)],[71,79,87,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,5066022690875,0,33264682680471,[(71, -2225793433295),(15, -1628165876470)],[79,95,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨17,2420499571217,0,17711400583124,[(69, 8819611577060),(21, -1302532701176)],[85,87,95,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,2415961109951,0,17688708276794,[(85, 22692306330),(71, 11024514471325),(23, -1628165876470)],[87,95,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,2861119796610,0,20359660396748,[(87, -2670952119954),(79, 13229417365590),(31, -1953799051764)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,2536724714743,0,18088894823679,[(79, 15175787856792),(47, -1953799051764)],[111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨21,331821820478,0,2654574563824,[(111, 15434320259855),(95, 17705085832924),(63, -2279432227058)],[127,255]⟩] (List.replicate 111 (default : Site)))) (HAppend.hAppend [⟨22,2204902894265,0,17639223154120,[(111, 2322752743346)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,0,0,0,[(239, 17639223154120),(127, 2654574563824)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,239]⟩
def initial : Sparse.Cells := [(23, 76, 267391535486622),(22, 16, -186609810220848),(21, 60, 12499301412110),(20, 16, -223773854114384),(19, 28, -453677559909584),(18, 10, -145841059488998),(17, 2, -30073885500951),(16, 9, -241914493413920),(15, 4, -95677997011756),(14, 1, -22591286292756),(13, 16, -16269896410546),(12, 7, -104764858049244),(11, 2, -16875437222030),(10, 9, -140693050631560),(9, 4, -57719955968371),(8, 1, -14999678084079),(7, 5, -129192493286634),(6, 2, -37109821031086),(5, 3, -69197266460536),(4, 1, -21614386766874),(3, 2, -34438868911132),(2, 1, -17228511378098),(1, 1, -17228511378098),(0, 1, -17233049839364)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,8,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,4,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨43,3,[]⟩,⟨47,2,[]⟩,⟨63,1,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08569

namespace NOTTKernel.R08569
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08569

namespace NOTTKernel.R08569
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08569

namespace NOTTKernel.R08569
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08569

namespace NOTTKernel.R08569
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08569

namespace NOTTKernel.R08569
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08569

namespace NOTTKernel.R08569
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,5,111],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08569
