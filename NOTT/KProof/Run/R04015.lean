import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04015
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,31,15,143],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10075801621897,[],[[28783426413800000,3,5,6,5],[48560828679310000,7,6,7],[26154527742080000000,1,8],[2249052496156000000000,5,7,8],[84224024330000000,1,0],[84224024330000000,1,1],[84224024330000000,1,2],[84224024330000000,1,3],[84224024330000000,1,4],[84224024330000000,1,5],[84224024330000000,1,6],[84224024330000000,1,7]]⟩
def wire : List Int := (([9,2,-25746021358436,33,0,0,0,2682831993670,0,0,1,1,0,2674409591237,0,1,0,8422402433,2,1,1,2701178177802,0,1,0,-18346184132,3,2,1,2692755775369,0,2,2,16844804866,1,-36692368264,5,2,1,2665987188804,0,1,1,16844804866,7,3,1,2684333372936] ++ ([0,2,5,-55038552396,3,25267207299,9,2,1,2665987188804,0,1,1,16844804866,11,3,1,2684333372936,0,2,9,-55038552396,3,25267207299,13,3,1,2657564786371,0,2,9,25267207299,5,25267207299,15,4,1,6131942863484,0,3,13,-13897512308452,11,-13790437962192,7,-13790437962192,23,4] ++ [1,2675910970503,0,1,7,33689609732,31,5,1,6123520461051,0,2,23,-17238047452740,15,42112012165,34,2,1,2378152924667,0,1,2,646050506270,35,3,1,2369730522234,0,2,34,25267207299,3,969075759405,39,4,1,2361308119801,0,2,35,33689609732,7,1292101012540,43,4,1,2361308119801])) ++ (([0,2,35,33689609732,11,1292101012540,47,5,1,5808917610349,0,3,43,-17238047452740,39,-17238047452740,15,1615126265675,55,5,1,2352885717368,0,2,39,42112012165,23,1615126265675,63,6,1,5800495207916,0,3,55,-20685656943288,47,50534414598,31,1938151518810,95,6,1,339870058001,0,1,31,34701902418300] ++ [127,7,1,16844804866,0,2,95,2261176771945,63,40485552821350,143,5,1,6481498336670,0,1,15,-1747777365930,159,6,1,6473075934237,0,2,143,50534414598,31,-2097332839116,175,6,1,6158473083535,0,2,143,1938151518810,47,-2097332839116,191,7,1,6150050681102,0,3,175,58956817031,159,2261176771945]) ++ ([63,-2446888312302,223,7,1,689425531187,0,2,159,40485552821350,95,-2446888312302,255,8,1,366400278052,0,3,223,2584202025080,191,46269203224400,127,-2796443785488,399,6,1,6115098058618,0,1,143,2198401668312,415,7,1,6106675656185,0,2,399,58956817031,159,2564801946364,431,7,1,5792072805483,0,2] ++ [399,2261176771945,175,2564801946364,447,8,1,5783650403050,0,3,431,67379219464,415,2584202025080,191,2931202224416,479,8,1,323025253135,0,2,415,46269203224400,223,2931202224416,511,9,1,0,0,3,479,2907227278215,447,52052853627450,255,3297602502468])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511],33,511,-25746021358436,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2682831993670,0,20230108719120,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (HAppend.hAppend [⟨1,2674409591237,0,20221686316687,[(0, 8422402433)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] [⟨2,2701178177802,0,20301992076382,[(0, -18346184132)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2692755775369,0,20285147271516,[(2, 16844804866),(1, -36692368264)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2665987188804,0,20204841511821,[(1, 16844804866)],[5,7,13,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,2684333372936,0,20259880064217,[(5, -55038552396),(3, 25267207299)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,2665987188804,0,23634104818237,[(1, 16844804866)],[9,11,13,15,31,43,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,2684333372936,0,23715911957198,[(9, -55038552396),(3, 25267207299)],[11,15,31,43,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,2657564786371,0,23608837610938,[(9, 25267207299),(5, 25267207299)],[13,15,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,6131942863484,0,37506349919390,[(13, -13897512308452),(11, -13790437962192),(7, -13790437962192)],[15,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2675910970503,0,20226190454485,[(7, 33689609732)],[23,31,55,63,95,127,159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,6123520461051,0,37464237907225,[(23, -17238047452740),(15, 42112012165)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨12,2378152924667,0,20402123424238,[(2, 646050506270)],[34,35,39,43,47,55,63,127,175,191,255,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,2369730522234,0,20376856216939,[(34, 25267207299),(3, 969075759405)],[35,39,43,47,55,63,127,175,191,255,431,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,2361308119801,0,20343166607207,[(35, 33689609732),(7, 1292101012540)],[39,47,55,63,127,175,191,255,431,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨15,2361308119801,0,23799198500188,[(35, 33689609732),(11, 1292101012540)],[43,47,63,127,175,191,255,431,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨16,5808917610349,0,41037245952928,[(43, -17238047452740),(39, -17238047452740),(15, 1615126265675)],[47,63,127,175,191,255,431,447,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,2352885717368,0,20301054595042,[(39, 42112012165),(23, 1615126265675)],[55,63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,5800495207916,0,40986711538330,[(55, -20685656943288),(47, 50534414598),(31, 1938151518810)],[63,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,339870058001,0,2762335488925,[(31, 34701902418300)],[95,127,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,16844804866,0,501158716980,[(95, 2261176771945),(63, 40485552821350)],[127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,6481498336670,0,46374516738579,[(15, -1747777365930)],[143,159,175,191,223,255,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,6473075934237,0,46323982323981,[(143, 50534414598),(31, -2097332839116)],[159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,6158473083535,0,49625762543899,[(143, 1938151518810),(47, -2097332839116)],[175,191,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,6150050681102,0,49566805726868,[(175, 58956817031),(159, 2261176771945),(63, -2446888312302)],[191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,689425531187,0,5838429502631,[(159, 40485552821350),(95, -2446888312302)],[223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,366400278052,0,3297602502468,[(223, 2584202025080),(191, 46269203224400),(127, -2796443785488)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 143 (default : Site)) [⟨27,6115098058618,0,49235387319646,[(143, 2198401668312)],[399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,6106675656185,0,49176430502615,[(399, 58956817031),(159, 2564801946364)],[415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,5792072805483,0,52120232846914,[(399, 2261176771945),(175, 2564801946364)],[431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,5783650403050,0,52052853627450,[(431, 67379219464),(415, 2584202025080),(191, 2931202224416)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,323025253135,0,2907227278215,[(415, 46269203224400),(223, 2931202224416)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨32,0,0,0,[(479, 2907227278215),(447, 52052853627450),(255, 3297602502468)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,143,159,175,191,223,255,399,415,431,447,479]⟩
def initial : Sparse.Cells := [(32, 375, 3052460926440969),(31, 57, 156639513592200),(30, 150, -5769839549778478),(29, 36, -1386011498425064),(28, 27, -1061632281625940),(27, 8, -312817776560484),(26, 168, 138023743236868),(25, 30, -118932758573140),(24, 87, -3649409469829530),(23, 28, -1163097590538332),(22, 19, -798017396582620),(21, 8, -330404989906980),(20, 51, -53962136575774),(19, 11, -63225094160848),(18, 40, -1635032099760321),(17, 9, -219994365507939),(16, 20, -806251155999512),(15, 6, -147946412856246),(14, 6, -147946412856246),(13, 3, -74676712372158),(12, 1, -25118317036298),(11, 11, -444946020762148),(10, 3, -77146003521708),(9, 8, -316422770979540),(8, 2, -51390973887676),(7, 3, -77247072350904),(6, 1, -25720754151137),(5, 3, -77247072350904),(4, 1, -25720754151137),(3, 2, -51521814061969),(2, 1, -25764367542568),(1, 1, -25737598956003),(0, 1, -25746021358436)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,8,[]⟩,⟨3,6,[]⟩,⟨5,5,[]⟩,⟨7,4,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,4,[]⟩,⟨31,0,[]⟩,⟨34,4,[]⟩,⟨35,3,[]⟩,⟨39,2,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨95,4,[]⟩,⟨127,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨399,0,[]⟩,⟨415,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R04015

namespace NOTTKernel.R04015
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04015

namespace NOTTKernel.R04015
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04015

namespace NOTTKernel.R04015
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04015

namespace NOTTKernel.R04015
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04015

namespace NOTTKernel.R04015
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R04015

namespace NOTTKernel.R04015
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,31,15,143],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04015
