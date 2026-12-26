import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00888
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,31,47],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10067152355776,[],[[48917664789070000,7,4,5],[2306116765339000000000,5,5,7],[10823352109300000,25,6,20000,159707],[129282485678400000000,25,7,20,173],[83940444720000000,1,0],[83940444720000000,1,1],[83940444720000000,1,2],[83940444720000000,1,3],[83940444720000000,1,4],[83940444720000000,1,5],[83940444720000000,1,6],[83940444720000000,1,7]]⟩
def wire : List Int := (([8,4,-22858255930150,24,0,0,0,2869269111529,0,0,1,1,1,2860875067057,0,1,0,8394044472,2,1,1,6382840390729,0,1,0,-3513571279200,3,2,1,6374446346257,0,2,2,16788088944,1,-7027142558400,5,2,1,2852481022585,0,1,1,16788088944,7,3,1,6366052301785] ++ [0,2,5,-10540713837600,3,25182133416,9,2,1,2852481022585,0,1,1,16788088944,11,3,1,6366052301785,0,2,9,-10540713837600,3,25182133416,13,3,1,2844086978113,0,2,9,25182133416,5,25182133416,15,4,1,6357658257313,0,3,13,-14054285116800,11,33576177888,7,33576177888,23,4]) ++ ([1,250043220074,0,1,7,24464036326844,31,5,1,241649175602,0,2,23,41970222360,15,30580045408555,34,2,1,6653979294486,0,1,2,-542277807514,35,3,1,6645585250014,0,2,34,25182133416,3,-813416711271,39,4,1,6637191205542,0,2,35,33576177888,7,-1084555615028,43,4,1,6637191205542] ++ ([0,2,35,33576177888,11,-1084555615028,47,5,1,6628797161070,0,3,43,41970222360,39,41970222360,15,-1355694518785,55,5,1,521182123831,0,2,39,30580045408555,23,-1355694518785,63,6,1,512788079359,0,3,55,50364266832,47,36696054490266,31,-1626833422542,95,6,1,16788088944,0,1,31,1349166519948] ++ [127,7,1,287926992701,0,2,95,-1897972326299,63,1574027606606,175,6,1,6340870168369,0,1,47,1727561956206,191,7,1,224861086658,0,2,175,42812063571977,63,2015488948907,255,8,1,0,0,2,191,1798888693264,127,2303415941608])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,175,191,255],24,255,-22858255930150,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2869269111529,0,15745084980277,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,175,191,255]⟩] [⟨1,2860875067057,0,15736690935805,[(0, 8394044472)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,175,191,255]⟩]) (HAppend.hAppend [⟨2,6382840390729,0,26302586906821,[(0, -3513571279200)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,95,127,175,191,255]⟩] (HAppend.hAppend [⟨3,6374446346257,0,26285798817877,[(2, 16788088944),(1, -7027142558400)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2852481022585,0,15719902846861,[(1, 16788088944)],[5,7,13,15,23,31,39,47,55,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,6366052301785,0,26260616684461,[(5, -10540713837600),(3, 25182133416)],[7,15,23,31,39,47,55,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2852481022585,0,18305552560428,[(1, 16788088944)],[9,11,13,15,31,43,47,63,95,127,175,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,6366052301785,0,32368231721700,[(9, -10540713837600),(3, 25182133416)],[11,15,31,43,47,63,95,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,2844086978113,0,18280370427012,[(9, 25182133416),(5, 25182133416)],[13,15,31,47,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,6357658257313,0,32334655543812,[(13, -14054285116800),(11, 33576177888),(7, 33576177888)],[15,31,47,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,250043220074,0,1796580357617,[(7, 24464036326844)],[23,31,55,63,95,127,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,241649175602,0,1754610135257,[(23, 41970222360),(15, 30580045408555)],[31,63,95,127,191,255]⟩] (List.replicate 2 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,6653979294486,0,34503545628862,[(2, -542277807514)],[34,35,39,43,47,55,63,127,175,191,255]⟩] [⟨13,6645585250014,0,34478363495446,[(34, 25182133416),(3, -813416711271)],[35,39,43,47,55,63,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,6637191205542,0,34444787317558,[(35, 33576177888),(7, -1084555615028)],[39,47,55,63,127,175,191,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,6637191205542,0,40552402354797,[(35, 33576177888),(11, -1084555615028)],[43,47,63,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,6628797161070,0,40510432132437,[(43, 41970222360),(39, 41970222360),(15, -1355694518785)],[47,63,127,175,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,521182123831,0,3864741909003,[(39, 30580045408555),(23, -1355694518785)],[55,63,127,191,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,512788079359,0,3814377642171,[(55, 50364266832),(47, 36696054490266),(31, -1626833422542)],[63,127,191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,16788088944,0,405443615309,[(31, 1349166519948)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,287926992701,0,2303415941608,[(95, -1897972326299),(63, 1574027606606)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨21,6340870168369,0,44610952265241,[(47, 1727561956206)],[175,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨22,224861086658,0,1798888693264,[(175, 42812063571977),(63, 2015488948907)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨23,0,0,0,[(191, 1798888693264),(127, 2303415941608)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,175,191]⟩
def initial : Sparse.Cells := [(23, 111, 732532290990899),(22, 60, 413877672402413),(21, 20, -583336914942480),(20, 51, 93247083970638),(19, 11, -9190082653386),(18, 40, 60353757949073),(17, 9, -14206374170359),(16, 20, -617888154066600),(15, 6, -177456205113880),(14, 6, -177456205113880),(13, 3, -84747799870474),(12, 1, -26914105016864),(11, 11, -24030914372814),(10, 3, -16163357951454),(9, 8, -252633830356880),(8, 2, -45615783326636),(7, 3, -89555466931986),(6, 1, -22833073796734),(5, 3, -89555466931986),(4, 1, -22833073796734),(3, 2, -56232043564484),(2, 1, -26371827209350),(1, 1, -22849861885678),(0, 1, -22858255930150)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,7,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,4,[]⟩,⟨7,2,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,14,[]⟩,⟨31,2,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00888

namespace NOTTKernel.R00888
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00888

namespace NOTTKernel.R00888
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00888

namespace NOTTKernel.R00888
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00888

namespace NOTTKernel.R00888
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00888

namespace NOTTKernel.R00888
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00888

namespace NOTTKernel.R00888
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,31,47],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00888
