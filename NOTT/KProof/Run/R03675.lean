import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03675
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,11,34],2)
def packet : Insertion.Rows.Replay.Packet := ⟨134303400000000000,1356464340000000000000,[1,1,1,2,1,3,1,3,2,8,3,11,1,3,6,6,20,9,40,3,11,22,9,40,102,1,4,10,10,40,19,99,19,99,300],[[6565868054403612570000000,7,4,5],[163971598658632380000000000,1,6],[4089616923155128596000000000,1,7],[249303905624982700800000000000,5,5,7],[22532770466190393750000000,9,1,2],[16787925000000000000000000,1,0],[16787925000000000000000000,1,1],[16787925000000000000000000,1,2],[16787925000000000000000000,1,3],[16787925000000000000000000,1,4],[16787925000000000000000000,1,5],[1,34,1,0,2253277046619039375000000000],[1,34,5,1,15142021753279944600000000000]]⟩
def wire : List Int := ((([8,2,-28258207856062,35,0,0,0,3242148800263,0,0,1,1,0,3229648800263,16777513053,1,0,12500000000,2,1,1,6301042049557,0,1,0,-3058893249294,3,2,1,6288542049557,0,2,2,25000000000,1,-6117786498588,5,2,1,3217148800263,-112744887719,1,1,25000000000,7,3,1,6276042049557] ++ [0,2,5,-9176679747882,3,37500000000,9,2,1,3217148800263,0,1,1,25000000000,11,3,1,6276042049557,0,2,9,-9176679747882,3,37500000000,13,3,1,3204648800263,0,2,9,37500000000,5,37500000000,15,4,1,6263542049557,0,3,13,-12235572997176,11,50000000000,7,50000000000,23,4]) ++ ([1,159590430071,0,1,7,24465806477944,31,5,1,147090430071,0,2,23,62500000000,15,30582258097430,34,2,1,7464826448838,0,1,2,-2327568798562,35,3,1,7452326448838,0,2,34,37500000000,3,-3491353197843,39,4,1,7439826448838,0,2,35,50000000000,7,-4655137597124,43,4,1,7439826448838] ++ [0,2,35,50000000000,11,-4655137597124,47,5,1,7427326448838,0,3,43,62500000000,39,62500000000,15,-5818921996405,55,5,1,1323374829352,0,2,39,30582258097430,23,-5818921996405,63,6,1,1310874829352,0,3,55,75000000000,47,36698709716916,31,-6982706395686,75,4,1,6153951619487,0,1,11,488361720280])) ++ (([79,5,1,6141451619487,0,2,75,62500000000,15,610452150350,95,6,1,25000000001,0,2,79,36698709716916,31,732542580420,107,5,1,7317736018768,0,2,75,-5818921996405,43,610452150350,111,6,1,7305236018768,0,3,107,75000000000,79,-6982706395686,47,732542580420,127,7,1,1188784399282,0,3] ++ [111,42815161336402,95,-8146490794967,63,854633010490,162,3,1,6276042049556,0,1,34,3566353197846,163,4,1,6263542049556,0,2,162,50000000000,35,4755137597128,167,5,1,6251042049556,0,2,163,62500000000,39,5943921996410,171,5,1,6251042049556,0,2,163,62500000000,43,5943921996410,175,6,1,6238542049556]) ++ ([0,3,171,75000000000,167,75000000000,47,7132706395692,183,6,1,134590430070,0,2,167,36698709716916,55,7132706395692,191,7,1,122090430070,0,3,183,87500000000,175,42815161336402,63,8321490794974,235,6,1,6128951619486,0,2,171,732542580420,107,7132706395692,239,7,1,6116451619486,0,3,235,87500000000] ++ [175,854633010490,111,8321490794974,255,8,1,0,0,3,239,48931612955888,191,976723440560,127,9510275194256])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,75,79,95,107,111,127,162,163,167,171,175,183,191,235,239,255],35,255,-28258207856062,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3242148800263,0,17485453709771,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,75,79,95,107,111,127,162,163,167,171,175,183,191,235,239,255]⟩] [⟨1,3229648800263,16777513053,17472953709771,[(0, 12500000000)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,163,167,171,175,183,191,235,239,255]⟩]) (HAppend.hAppend [⟨2,6301042049557,0,26687133457653,[(0, -3058893249294)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,75,79,95,107,111,127,162,163,167,171,175,183,191,235,239,255]⟩] [⟨3,6288542049557,0,26662133457653,[(2, 25000000000),(1, -6117786498588)],[3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,163,167,171,175,183,191,235,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3217148800263,-112744887719,17447953709771,[(1, 25000000000)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,6276042049557,0,26624633457653,[(5, -9176679747882),(3, 37500000000)],[7,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3217148800263,0,20480512079963,[(1, 25000000000)],[9,11,13,15,31,43,47,63,75,79,95,107,111,127,171,175,191,235,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,6276042049557,0,32728585077139,[(9, -9176679747882),(3, 37500000000)],[11,15,31,43,47,63,75,79,95,107,111,127,171,175,191,235,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3204648800263,0,20443012079963,[(9, 37500000000),(5, 37500000000)],[13,15,31,47,63,79,95,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6263542049557,0,32678585077139,[(13, -12235572997176),(11, 50000000000),(7, 50000000000)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,159590430071,0,2158826979709,[(7, 24465806477944)],[23,31,55,63,95,127,183,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,147090430071,0,2096326979709,[(23, 62500000000),(15, 30582258097430)],[31,63,95,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨12,7464826448838,0,38866687933682,[(2, -2327568798562)],[34,35,39,43,47,55,63,107,111,127,162,163,167,171,175,183,191,235,239,255]⟩]) (HAppend.hAppend [⟨13,7452326448838,0,38829187933682,[(34, 37500000000),(3, -3491353197843)],[35,39,43,47,55,63,107,111,127,163,167,171,175,183,191,235,239,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,7439826448838,0,38779187933682,[(35, 50000000000),(7, -4655137597124)],[39,47,55,63,111,127,167,175,183,191,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,7439826448838,0,46059423952450,[(35, 50000000000),(11, -4655137597124)],[43,47,63,107,111,127,171,175,191,235,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,7427326448838,0,45996923952450,[(43, 62500000000),(39, 62500000000),(15, -5818921996405)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨17,1323374829352,0,8196929836252,[(39, 30582258097430),(23, -5818921996405)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,1310874829352,0,9298214235534,[(55, 75000000000),(47, 36698709716916),(31, -6982706395686)],[63,127,191,255]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨19,6153951619487,0,38124994116205,[(11, 488361720280)],[75,79,95,107,111,127,235,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨20,6141451619487,0,38062494116205,[(75, 62500000000),(15, 610452150350)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨21,25000000001,0,1363784399289,[(79, 36698709716916),(31, 732542580420)],[95,127,255]⟩] (List.replicate 11 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨22,7317736018768,0,52400436530658,[(75, -5818921996405),(43, 610452150350)],[107,111,127,235,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨23,7305236018768,0,52325436530658,[(107, 75000000000),(79, -6982706395686),(47, 732542580420)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,1188784399282,0,9510275194256,[(111, 42815161336402),(95, -8146490794967),(63, 854633010490)],[127,255]⟩] (List.replicate 34 (default : Site))) (HAppend.hAppend [⟨25,6276042049556,0,37875433157476,[(34, 3566353197846)],[162,163,167,171,175,183,191,235,239,255]⟩] [⟨26,6263542049556,0,37825433157476,[(162, 50000000000),(35, 4755137597128)],[163,167,171,175,183,191,235,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,6251042049556,0,37762933157476,[(163, 62500000000),(39, 5943921996410)],[167,175,183,191,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨28,6251042049556,0,43866884776962,[(163, 62500000000),(43, 5943921996410)],[171,175,191,235,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨29,6238542049556,0,43791884776962,[(171, 75000000000),(167, 75000000000),(47, 7132706395692)],[175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨30,134590430070,0,1064223440560,[(167, 36698709716916),(55, 7132706395692)],[183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨31,122090430070,0,976723440560,[(183, 87500000000),(175, 42815161336402),(63, 8321490794974)],[191,255]⟩]) (HAppend.hAppend (List.replicate 43 (default : Site)) [⟨32,6128951619486,0,49019112955888,[(171, 732542580420),(107, 7132706395692)],[235,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨33,6116451619486,0,48931612955888,[(235, 87500000000),(175, 854633010490),(111, 8321490794974)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨34,0,0,0,[(239, 48931612955888),(191, 976723440560),(127, 9510275194256)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,75,79,95,107,111,127,162,163,167,171,175,183,191,235,239]⟩
def initial : Sparse.Cells := [(34, 300, 3127527657098672),(33, 99, -3020875912994588),(32, 19, -575959746550499),(31, 99, 551763355897348),(30, 19, 35465094769933),(29, 40, -1252485933743180),(28, 10, -309133711310770),(27, 10, -309133711310770),(26, 4, -122008375674298),(25, 1, -30078316706072),(24, 102, -314333158866552),(23, 40, -1561137684919469),(22, 9, -338345818605157),(21, 22, -42420059949044),(20, 11, -382935308534686),(19, 3, -101512897903110),(18, 40, -278344390384445),(17, 9, -86582648649685),(16, 20, -778372639035480),(15, 6, -223038867614932),(14, 6, -223038867614932),(13, 3, -106245471759610),(12, 1, -33644669903918),(11, 11, -71228526685054),(10, 3, -29580563630118),(9, 8, -286493527834376),(8, 2, -56366415712124),(7, 3, -102977983063950),(6, 1, -28220707856062),(5, 3, -102977983063950),(4, 1, -28333452743781),(3, 2, -65655595460006),(2, 1, -31317101105356),(1, 1, -28228930343009),(0, 1, -28258207856062)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,11,[]⟩,⟨3,11,[]⟩,⟨5,16,[]⟩,⟨7,14,[]⟩,⟨9,7,[]⟩,⟨11,5,[]⟩,⟨13,5,[]⟩,⟨15,4,[]⟩]
def batchB008 : List Choice := [⟨23,26,[1]⟩,⟨31,4,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,1,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨162,0,[]⟩,⟨163,0,[]⟩,⟨167,0,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨235,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R03675

namespace NOTTKernel.R03675
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03675

namespace NOTTKernel.R03675
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03675

namespace NOTTKernel.R03675
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03675

namespace NOTTKernel.R03675
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03675

namespace NOTTKernel.R03675
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03675

namespace NOTTKernel.R03675
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R03675

namespace NOTTKernel.R03675
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,11,34],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03675
