import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03654
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,7,55],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10048998156577,[],[[113141421047000000,4,3,4],[44342928947650000,7,4,5],[24552463926220000000,1,7],[1985171271716000000000,5,5,7],[61247695720000000,1,0],[61247695720000000,1,1],[61247695720000000,1,2],[61247695720000000,1,3],[61247695720000000,1,4],[61247695720000000,1,5],[61247695720000000,1,6]]⟩
def wire : List Int := (([8,2,-21293615934990,31,0,0,0,2498119779624,0,0,1,1,0,2574361964575,0,1,0,-76242184951,2,1,1,5579309780762,0,1,0,-3081190001138,3,2,1,5655551965713,0,2,2,-152484369902,1,-6162380002276,5,2,1,2568237195003,0,1,1,12249539144,7,3,1,5731794150664] ++ ([0,2,5,-9490670866983,3,-228726554853,9,2,1,1354456030011,0,1,1,2439811869128,11,3,1,4435646031149,0,2,9,-9243570003414,3,3659717803692,13,3,1,1348331260439,0,2,9,18374308716,5,3659717803692,15,4,1,4511888216100,0,3,13,-12654227822644,11,-304968739804,7,4879623738256,23,4] ++ [1,1238280243281,0,1,7,17974055629532,31,5,1,18374308717,0,2,23,6099529672820,15,22467569536915,34,2,1,6037135362523,0,1,2,-915651163522,35,3,1,6113377547474,0,2,34,-228726554853,3,-1373476745283,39,4,1,6189619732425,0,2,35,-304968739804,7,-1831302327044,43,4,1,4893471612910])) ++ (([0,2,35,4879623738256,11,-1831302327044,47,5,1,4969713797861,0,3,43,-381210924755,39,6099529672820,15,-2289127908805,55,5,1,1696105825042,0,2,39,22467569536915,23,-2289127908805,63,6,1,476199890478,0,3,55,7319435607384,47,26961083444298,31,-2746953490566,71,4,1,5725669381092,0,1,7,24499078288] ++ [79,5,1,4505763446528,0,2,71,6099529672820,15,30623847860,87,5,1,1232155473709,0,2,71,22467569536915,23,30623847860,95,6,1,12249539145,0,3,87,7319435607384,79,26961083444298,31,36748617432,103,5,1,6183494962853,0,2,71,-2289127908805,39,30623847860,111,6,1,4963589028289,0,3]) ++ ([103,7319435607384,79,-2746953490566,47,36748617432,119,6,1,1689981055470,0,3,103,26961083444298,87,-2746953490566,55,36748617432,127,7,1,470075120906,0,4,119,8539341541948,111,31454597351681,95,-3204779072327,63,42873387004,183,6,1,1226030704136,0,1,55,2820450725436,191,7,1,6124769572,0,2,183,8539341541948] ++ [63,3290525846342,247,7,1,1219905934564,0,2,183,42873387004,119,3290525846342,255,8,1,0,0,3,247,9759247476512,191,48998156576,127,3760600967248])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,71,79,87,95,103,111,119,127,183,191,247,255],31,255,-21293615934990,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2498119779624,0,12787856219516,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,71,79,87,95,103,111,119,127,183,191,247,255]⟩] (HAppend.hAppend [⟨1,2574361964575,0,12864098404467,[(0, -76242184951)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,183,191,247,255]⟩] [⟨2,5579309780762,0,24284944889949,[(0, -3081190001138)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,71,79,87,95,103,111,119,127,183,191,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5655551965713,0,24437429259851,[(2, -152484369902),(1, -6162380002276)],[3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,183,191,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2568237195003,0,14065630030315,[(1, 12249539144)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,183,191,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,5731794150664,0,24666155814704,[(5, -9490670866983),(3, -228726554853)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1354456030011,0,10424286535339,[(1, 2439811869128)],[9,11,13,15,31,43,47,63,79,95,111,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4435646031149,0,22755171309463,[(9, -9243570003414),(3, 3659717803692)],[11,15,31,43,47,63,79,95,111,127,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1348331260439,0,10405912226623,[(9, 18374308716),(5, 3659717803692)],[13,15,31,47,63,79,95,111,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4511888216100,0,23060140049267,[(13, -12654227822644),(11, -304968739804),(7, 4879623738256)],[15,31,47,63,79,95,111,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,1238280243281,0,6692100185172,[(7, 17974055629532)],[23,31,55,63,87,95,119,127,183,191,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,18374308717,0,592570512352,[(23, 6099529672820),(15, 22467569536915)],[31,63,95,127,191,255]⟩] (List.replicate 2 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,6037135362523,0,32592833852560,[(2, -915651163522)],[34,35,39,43,47,55,63,103,111,119,127,183,191,247,255]⟩] (HAppend.hAppend [⟨13,6113377547474,0,32821560407413,[(34, -228726554853),(3, -1373476745283)],[35,39,43,47,55,63,103,111,119,127,183,191,247,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,6189619732425,0,33126529147217,[(35, -304968739804),(7, -1831302327044)],[39,47,55,63,103,111,119,127,183,191,247,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,4893471612910,0,29919396522461,[(35, 4879623738256),(11, -1831302327044)],[43,47,63,111,127,191,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,4969713797861,0,30300607447216,[(43, -381210924755),(39, 6099529672820),(15, -2289127908805)],[47,63,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,1696105825042,0,10658959610302,[(39, 22467569536915),(23, -2289127908805)],[55,63,119,127,183,191,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,476199890478,0,3339524002918,[(55, 7319435607384),(47, 26961083444298),(31, -2746953490566)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,5725669381092,0,30342827039220,[(7, 24499078288)],[71,79,87,95,103,111,119,127,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,4505763446528,0,27516905339219,[(71, 6099529672820),(15, 30623847860)],[79,95,111,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,1232155473709,0,7875257502305,[(71, 22467569536915),(23, 30623847860)],[87,95,119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨22,12249539145,0,555821894921,[(87, 7319435607384),(79, 26961083444298),(31, 36748617432)],[95,127,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,6183494962853,0,39261025953494,[(71, -2289127908805),(39, 30623847860)],[103,111,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,4963589028289,0,35215198318929,[(103, 7319435607384),(79, -2746953490566),(47, 36748617432)],[111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,1689981055470,0,12299942509196,[(103, 26961083444298),(87, -2746953490566),(55, 36748617432)],[119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,470075120906,0,3760600967248,[(119, 8539341541948),(111, 31454597351681),(95, -3204779072327),(63, 42873387004)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 55 (default : Site)) [⟨27,1226030704136,0,8588339698524,[(55, 2820450725436)],[183,191,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,6124769572,0,48998156576,[(183, 8539341541948),(63, 3290525846342)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 55 (default : Site)) [⟨29,1219905934564,0,9759247476512,[(183, 42873387004),(119, 3290525846342)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨30,0,0,0,[(247, 9759247476512),(191, 48998156576),(127, 3760600967248)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,71,79,87,95,103,111,119,127,183,191,247]⟩
def initial : Sparse.Cells := [(30, 214, 1014950973807940),(29, 33, -117283717630366),(28, 49, 126982407893332),(27, 9, -46220743832731),(26, 132, 184396879471118),(25, 24, -150421454592879),(24, 40, -995573231496703),(23, 9, -260075144149717),(22, 28, -9445690963147),(21, 6, -45240277693681),(20, 11, -269221207379486),(19, 3, -83291763750869),(18, 40, -35271956005149),(17, 9, -71604800361655),(16, 20, -502670284386370),(15, 6, -144094410414770),(14, 6, -170099739759593),(13, 3, -80325665573316),(12, 1, -25290457099650),(11, 11, -35876972213314),(10, 3, -29443094097137),(9, 8, -204473023429957),(8, 2, -36609562719202),(7, 3, -72913709075090),(6, 1, -18930046250813),(5, 3, -83365260985733),(4, 1, -21357608580797),(3, 2, -52059528428247),(2, 1, -24374805936128),(1, 1, -21369858119941),(0, 1, -21293615934990)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,8,[]⟩,⟨7,0,[]⟩,⟨9,9,[]⟩,⟨11,5,[]⟩,⟨13,5,[]⟩,⟨15,4,[]⟩,⟨23,13,[]⟩,⟨31,5,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R03654

namespace NOTTKernel.R03654
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03654

namespace NOTTKernel.R03654
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03654

namespace NOTTKernel.R03654
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03654

namespace NOTTKernel.R03654
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03654

namespace NOTTKernel.R03654
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R03654

namespace NOTTKernel.R03654
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,7,55],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03654
