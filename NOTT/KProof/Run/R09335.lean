import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09335
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,15,79],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10014919704423,[],[[206587258879100000,4,4,5],[39670637056040000,7,5,6],[30461853660140000000,1,7],[922743302643000000000,5,6,7],[18649630530000000,1,0],[18649630530000000,1,1],[18649630530000000,1,2],[18649630530000000,1,3],[18649630530000000,1,4],[18649630530000000,1,5],[18649630530000000,1,6]]⟩
def wire : List Int := (([8,7,-26457223326352,21,0,0,0,3059240107383,0,0,1,1,0,3057375144330,0,1,0,1864963053,2,1,0,3057375144330,0,1,0,1864963053,3,2,1,3055510181277,0,2,2,3729926106,1,3729926106,5,2,1,3205905705741,0,1,1,-297061122822,7,3,1,3204040742688] ++ [0,2,5,5594889159,3,-445591684233,11,3,1,3053645218224,0,1,3,5594889159,15,4,1,5261328290770,0,2,11,-8830732290184,7,-8229150192328,21,3,1,987772629434,0,1,5,6654399228921,23,4,1,985907666381,0,2,21,7459852212,7,8872532305228,31,5,1,3043195214463,0,2]) ++ ([23,-10286437740410,15,11090665381535,47,5,1,2221863002413,0,1,15,15197326441785,63,6,1,3729926106,0,2,47,13308798457842,31,18236791730142,79,5,1,7381040428035,0,1,15,-10598560686325,95,6,1,5162907351728,0,2,79,13308798457842,31,-12718272823590,111,6,1,4341575139678,0,2,79,18236791730142] ++ ([47,-12718272823590,127,7,1,2123442063371,0,3,111,15526931534149,95,21276257018499,63,-14837984960855,207,6,1,5257598364664,0,1,79,12740652380226,223,7,1,3039465288357,0,2,207,15526931534149,95,14864094443597,239,7,1,2218133076307,0,2,207,21276257018499,111,14864094443597,255,8,1,0,0,3] ++ [239,17745064610456,223,24315722306856,127,16987536506968])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,207,223,239,255],21,255,-26457223326352,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3059240107383,0,16466568457209,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,207,223,239,255]⟩] [⟨1,3057375144330,0,16464703494156,[(0, 1864963053)],[1,3,5,7,11,15,21,23,31,47,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,3057375144330,0,18530576082946,[(0, 1864963053)],[2,3,7,11,15,23,31,47,63,79,95,111,127,207,223,239,255]⟩] [⟨3,3055510181277,0,18526846156840,[(2, 3729926106),(1, 3729926106)],[3,7,11,15,23,31,47,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3205905705741,0,16761764616978,[(1, -297061122822)],[5,7,15,21,23,31,47,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3204040742688,0,18972437841073,[(5, 5594889159),(3, -445591684233)],[7,15,23,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,3053645218224,0,21824944155556,[(3, 5594889159)],[11,15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,5261328290770,0,30655676445740,[(11, -8830732290184),(7, -8229150192328)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,987772629434,0,10107365388057,[(5, 6654399228921)],[21,23,31,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,985907666381,0,10099905535845,[(21, 7459852212),(7, 8872532305228)],[23,31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,3043195214463,0,20386343276255,[(23, -10286437740410),(15, 11090665381535)],[31,63,95,127,223,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,2221863002413,0,15458350003955,[(15, 15197326441785)],[47,63,111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,3729926106,0,2149551546113,[(47, 13308798457842),(31, 18236791730142)],[63,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,7381040428035,0,50751259771259,[(15, -10598560686325)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,5162907351728,0,38263793525467,[(79, 13308798457842),(31, -12718272823590)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,4341575139678,0,32514468041117,[(79, 18236791730142),(47, -12718272823590)],[111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,2123442063371,0,16987536506968,[(111, 15526931534149),(95, 21276257018499),(63, -14837984960855)],[127,255]⟩]) (HAppend.hAppend (List.replicate 79 (default : Site)) (HAppend.hAppend [⟨17,5257598364664,0,39021321628955,[(79, 12740652380226)],[207,223,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,3039465288357,0,24315722306856,[(207, 15526931534149),(95, 14864094443597)],[223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,2218133076307,0,17745064610456,[(207, 21276257018499),(111, 14864094443597)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,0,0,0,[(239, 17745064610456),(223, 24315722306856),(127, 16987536506968)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,79,95,111,127,207,223,239]⟩
def initial : Sparse.Cells := [(20, 72, 98782472060998),(19, 15, -211027629971672),(18, 19, -391524221866902),(17, 5, -165071788623729),(16, 38, -672366756352316),(15, 10, -300978070876408),(14, 14, -512184413124276),(13, 5, -228775050524859),(12, 14, -104609396500138),(11, 5, -99795614884309),(10, 9, -235488899476317),(9, 4, -74014228329118),(8, 1, -20098020257200),(7, 5, -175782247093234),(6, 2, -52892067096068),(5, 3, -80541264839814),(4, 1, -26752419486121),(3, 2, -52903256874386),(2, 1, -26455358363299),(1, 1, -26455358363299),(0, 1, -26457223326352)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,14,[]⟩,⟨5,19,[]⟩,⟨7,9,[]⟩,⟨11,5,[]⟩,⟨15,4,[]⟩,⟨21,13,[]⟩,⟨23,8,[]⟩,⟨31,2,[]⟩,⟨47,4,[]⟩,⟨63,2,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩]
def batchB016 : List Choice := [⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB016)⟩
end NOTTKernel.R09335

namespace NOTTKernel.R09335
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09335

namespace NOTTKernel.R09335
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09335

namespace NOTTKernel.R09335
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09335

namespace NOTTKernel.R09335
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09335

namespace NOTTKernel.R09335
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB016 : batchB016.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09335

namespace NOTTKernel.R09335
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB016)
end NOTTKernel.R09335

namespace NOTTKernel.R09335
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,15,79],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09335
