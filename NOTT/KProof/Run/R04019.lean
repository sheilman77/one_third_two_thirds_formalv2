import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04019
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,31,15,223],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10038341951235,[],[[14581935335700000,3,5,6,5],[49270903233210000,7,6,7],[25582743806530000000,1,8],[2373076159472000000000,5,7,8],[42602168040000000,1,0],[42602168040000000,1,1],[42602168040000000,1,2],[42602168040000000,1,3],[42602168040000000,1,4],[42602168040000000,1,5],[42602168040000000,1,6],[42602168040000000,1,7]]⟩
def wire : List Int := (([9,2,-24997587589719,29,0,0,0,2592356115083,0,0,1,1,0,2588095898279,0,1,0,4260216804,2,1,1,2601657098142,0,1,0,-9300983059,3,2,1,2597396881338,0,2,2,8520433608,1,-18601966118,5,2,1,2583835681475,0,1,1,8520433608,7,3,1,2593136664534] ++ ([0,2,5,-27902949177,3,12780650412,9,2,1,2583835681475,0,1,1,8520433608,11,3,1,2593136664534,0,2,9,-27902949177,3,12780650412,13,3,1,2579575464671,0,2,9,12780650412,5,12780650412,15,4,1,6186580907064,0,3,13,-14428021769572,11,-14373776970120,7,-14373776970120,23,4] ++ [1,2588876447730,0,1,7,17040867216,31,5,1,6182320690260,0,2,23,-17967221212650,15,21301084020,34,2,1,2438016328119,0,1,2,327281540046,35,3,1,2433756111315,0,2,34,12780650412,3,490922310069,39,4,1,2429495894511,0,2,35,17040867216,7,654563080092,43,4,1,2429495894511])) ++ ([0,2,35,17040867216,11,654563080092,47,5,1,6022940137041,0,3,43,-17967221212650,39,-17967221212650,15,818203850115,55,5,1,2425235677707,0,2,39,21301084020,23,818203850115,63,6,1,6018679920237,0,3,55,-21560665455180,47,25561300824,31,981844620138,95,6,1,172161203631,0,1,31,36060956919774] ++ ([127,7,1,8520433608,0,2,95,1145485390161,63,42071116406403,143,5,1,6363258694637,0,1,15,-883388937865,159,6,1,6358998477833,0,2,143,25561300824,31,-1060066725438,175,6,1,6199617924614,0,2,143,981844620138,47,-1060066725438,191,7,1,6195357707810,0,3,175,29821517628,159,1145485390161] ++ [63,-1236744513011,223,7,1,348838991204,0,2,159,42071116406403,95,-1236744513011,255,8,1,185198221181,0,3,223,1309126160184,191,48081275893032,127,-1413422300584,479,8,1,163640770023,0,1,223,1481585769448,511,9,1,0,0,2,479,1472766930207,255,1666783990629])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,143,159,175,191,223,255,479,511],29,511,-24997587589719,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2592356115083,0,19494501355781,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,143,159,175,191,223,255,479,511]⟩] (HAppend.hAppend [⟨1,2588095898279,0,19490241138977,[(0, 4260216804)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,479,511]⟩] [⟨2,2601657098142,0,19530924738566,[(0, -9300983059)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,95,127,143,159,175,191,223,255,479,511]⟩])) (HAppend.hAppend [⟨3,2597396881338,0,19522404304958,[(2, 8520433608),(1, -18601966118)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2583835681475,0,19481720705369,[(1, 8520433608)],[5,7,13,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2593136664534,0,19509623654546,[(5, -27902949177),(3, 12780650412)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,2583835681475,0,23065863964840,[(1, 8520433608)],[9,11,13,15,31,43,47,63,95,127,143,159,175,191,223,255,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2593136664534,0,23107328113880,[(9, -27902949177),(3, 12780650412)],[11,15,31,43,47,63,95,127,143,159,175,191,223,255,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,2579575464671,0,23053083314428,[(9, 12780650412),(5, 12780650412)],[13,15,31,47,63,95,127,143,159,175,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6186580907064,0,37481105084000,[(13, -14428021769572),(11, -14373776970120),(7, -14373776970120)],[15,31,47,63,95,127,143,159,175,191,223,255,479,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,2588876447730,0,19492582787330,[(7, 17040867216)],[23,31,55,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,6182320690260,0,37459803999980,[(23, -17967221212650),(15, 21301084020)],[31,63,95,127,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨12,2438016328119,0,20814935242916,[(2, 327281540046)],[34,35,39,43,47,55,63,127,175,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨13,2433756111315,0,20802154592504,[(34, 12780650412),(3, 490922310069)],[35,39,43,47,55,63,127,175,191,255,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,2429495894511,0,20785113725288,[(35, 17040867216),(7, 654563080092)],[39,47,55,63,127,175,191,255,511]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,2429495894511,0,24382818184622,[(35, 17040867216),(11, 654563080092)],[43,47,63,127,175,191,255,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,6022940137041,0,42350039397272,[(43, -17967221212650),(39, -17967221212650),(15, 818203850115)],[47,63,127,175,191,255,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,2425235677707,0,20763812641268,[(39, 21301084020),(23, 818203850115)],[55,63,127,191,255,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,6018679920237,0,42324478096448,[(55, -21560665455180),(47, 25561300824),(31, 981844620138)],[63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,172161203631,0,1398847080206,[(31, 36060956919774)],[95,127,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,8520433608,0,253361690045,[(95, 1145485390161),(63, 42071116406403)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,6363258694637,0,45051030406882,[(15, -883388937865)],[143,159,175,191,223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,6358998477833,0,45025469106058,[(143, 25561300824),(31, -1060066725438)],[159,191,223,255,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,6199617924614,0,49777881401289,[(143, 981844620138),(47, -1060066725438)],[175,191,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨24,6195357707810,0,49748059883661,[(175, 29821517628),(159, 1145485390161),(63, -1236744513011)],[191,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,348838991204,0,2954352699655,[(159, 42071116406403),(95, -1236744513011)],[223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,185198221181,0,1666783990629,[(223, 1309126160184),(191, 48081275893032),(127, -1413422300584)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 223 (default : Site)) [⟨27,163640770023,0,1472766930207,[(223, 1481585769448)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,0,0,0,[(479, 1472766930207),(255, 1666783990629)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,143,159,175,191,223,255,479]⟩
def initial : Sparse.Cells := [(28, 198, 807218336964820),(27, 30, 5873659135194),(26, 168, 477141959497744),(25, 30, -38573913948246),(24, 87, -3619998649508561),(23, 28, -1152905839868864),(22, 19, -777276233644911),(21, 8, -322104761572300),(20, 51, -14545727214969),(19, 11, -47044702381871),(18, 40, -1662946020380989),(17, 9, -219041818874074),(16, 20, -817454500748908),(15, 6, -146677913464324),(14, 6, -146677913464324),(13, 3, -73695279240385),(12, 1, -24679607032732),(11, 11, -443715228499385),(10, 3, -74946323464215),(9, 8, -315037650069380),(8, 2, -49944052577790),(7, 3, -74997446065863),(6, 1, -24984806939307),(5, 3, -74997446065863),(4, 1, -24984806939307),(3, 2, -50010297478203),(2, 1, -25006888572778),(1, 1, -24993327372915),(0, 1, -24997587589719)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,8,[]⟩,⟨3,6,[]⟩,⟨5,5,[]⟩,⟨7,4,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,4,[]⟩,⟨31,0,[]⟩,⟨34,4,[]⟩,⟨35,3,[]⟩,⟨39,2,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨95,7,[1]⟩,⟨127,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R04019

namespace NOTTKernel.R04019
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04019

namespace NOTTKernel.R04019
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04019

namespace NOTTKernel.R04019
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04019

namespace NOTTKernel.R04019
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04019

namespace NOTTKernel.R04019
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R04019

namespace NOTTKernel.R04019
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,31,15,223],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04019
