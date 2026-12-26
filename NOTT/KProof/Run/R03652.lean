import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03652
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,7,43],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10094821924832,[],[[50000000000000000,7,4,5],[30429550637170000000,1,7],[1968897676887000000000,5,5,7],[118527406040000000,1,0],[118527406040000000,1,1],[118527406040000000,1,2],[118527406040000000,1,3],[118527406040000000,1,4],[118527406040000000,1,5],[118527406040000000,1,6]]⟩
def wire : List Int := (([8,2,-27261024233949,32,0,0,0,3125924247945,0,0,1,1,0,3114071507341,0,1,0,11852740604,2,1,1,6325719184228,0,1,0,-3199794936283,3,2,1,6313866443624,0,2,2,23705481208,1,-6399589872566,5,2,1,3102218766737,0,1,1,23705481208,7,3,1,6302013703020] ++ ([0,2,5,-9599384808849,3,35558221812,9,2,1,3102218766737,0,1,1,23705481208,11,3,1,6302013703020,0,2,9,-9599384808849,3,35558221812,13,3,1,3090366026133,0,2,9,35558221812,5,35558221812,15,4,1,6290160962416,0,3,13,-12799179745132,11,47410962416,7,47410962416,23,4] ++ [1,47410962416,0,1,7,25018410962416,31,5,1,35558221812,0,2,23,59263703020,15,31273013703020,34,2,1,7376071089850,0,1,2,-2100703811244,35,3,1,7364218349246,0,2,34,35558221812,3,-3151055716866,39,4,1,7352365608642,0,2,35,47410962416,7,-4201407622488,43,4,1,7352365608642])) ++ (([0,2,35,47410962416,11,-4201407622488,47,5,1,7340512868038,0,3,43,59263703020,39,59263703020,15,-5251759528110,55,5,1,1097762868038,0,2,39,31273013703020,23,-5251759528110,63,6,1,1085910127434,0,3,55,71116443624,47,37527616443624,31,-6302111433732,71,4,1,6290160962416,0,1,7,47410962416] ++ [79,5,1,6278308221812,0,2,71,59263703020,15,59263703020,87,5,1,35558221812,0,2,71,31273013703020,23,59263703020,95,6,1,23705481208,0,3,87,71116443624,79,37527616443624,31,71116443624,103,5,1,7340512868038,0,2,71,-5251759528110,39,59263703020,111,6,1,7328660127434,0,3]) ++ ([103,71116443624,79,-6302111433732,47,71116443624,119,6,1,1085910127434,0,3,103,37527616443624,87,-6302111433732,55,71116443624,127,7,1,1074057386830,0,4,119,82969184228,111,43782219184228,95,-7352463339354,63,82969184228,171,5,1,6278308221812,0,1,43,5370286934150,175,6,1,6266455481208,0,2,171,71116443624] ++ [47,6444344320980,191,7,1,11852740604,0,2,175,43782219184228,63,7518401707810,239,7,1,6254602740604,0,2,175,82969184228,111,7518401707810,255,8,1,0,0,3,239,50036821924832,191,94821924832,127,8592459094640])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,71,79,87,95,103,111,119,127,171,175,191,239,255],32,255,-27261024233949,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3125924247945,0,16824960277309,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,71,79,87,95,103,111,119,127,171,175,191,239,255]⟩] (HAppend.hAppend [⟨1,3114071507341,0,16813107536705,[(0, 11852740604)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,171,175,191,239,255]⟩] [⟨2,6325719184228,0,26448050567366,[(0, -3199794936283)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,71,79,87,95,103,111,119,127,171,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,6313866443624,0,26424345086158,[(2, 23705481208),(1, -6399589872566)],[3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,171,175,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3102218766737,0,16789402055497,[(1, 23705481208)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,175,191,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,6302013703020,0,26388786864346,[(5, -9599384808849),(3, 35558221812)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3102218766737,0,19820504378610,[(1, 23705481208)],[9,11,13,15,31,43,47,63,79,95,111,127,171,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,6302013703020,0,32631536864346,[(9, -9599384808849),(3, 35558221812)],[11,15,31,43,47,63,79,95,111,127,171,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3090366026133,0,19784946156798,[(9, 35558221812),(5, 35558221812)],[13,15,31,47,63,79,95,111,127,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,6290160962416,0,32584125901930,[(13, -12799179745132),(11, 47410962416),(7, 47410962416)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,47410962416,0,1370375901930,[(7, 25018410962416)],[23,31,55,63,87,95,119,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,35558221812,0,1311112198910,[(23, 59263703020),(15, 31273013703020)],[31,63,95,127,191,255]⟩] (List.replicate 2 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,7376071089850,0,39040322963514,[(2, -2100703811244)],[34,35,39,43,47,55,63,103,111,119,127,171,175,191,239,255]⟩] [⟨13,7364218349246,0,39004764741702,[(34, 35558221812),(3, -3151055716866)],[35,39,43,47,55,63,103,111,119,127,171,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,7352365608642,0,38957353779286,[(35, 47410962416),(7, -4201407622488)],[39,47,55,63,103,111,119,127,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,7352365608642,0,45200103779286,[(35, 47410962416),(11, -4201407622488)],[43,47,63,111,127,171,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,7340512868038,0,45140840076266,[(43, 59263703020),(39, 59263703020),(15, -5251759528110)],[47,63,111,127,175,191,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,1097762868038,0,7684340076266,[(39, 31273013703020),(23, -5251759528110)],[55,63,119,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,1085910127434,0,7613223632642,[(55, 71116443624),(47, 37527616443624),(31, -6302111433732)],[63,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,6290160962416,0,32584125901930,[(7, 47410962416)],[71,79,87,95,103,111,119,127,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,6278308221812,0,38767612198910,[(71, 59263703020),(15, 59263703020)],[79,95,111,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨21,35558221812,0,1311112198910,[(71, 31273013703020),(23, 59263703020)],[87,95,119,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,23705481208,0,1239995755286,[(87, 71116443624),(79, 37527616443624),(31, 71116443624)],[95,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨23,7340512868038,0,46203044722492,[(71, -5251759528110),(39, 59263703020)],[103,111,119,127,239,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,7328660127434,0,52374678278868,[(103, 71116443624),(79, -6302111433732),(47, 71116443624)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,1085910127434,0,8675428278868,[(103, 37527616443624),(87, -6302111433732),(55, 71116443624)],[119,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,1074057386830,0,8592459094640,[(119, 82969184228),(111, 43782219184228),(95, -7352463339354),(63, 82969184228)],[127,255]⟩]) (HAppend.hAppend (List.replicate 43 (default : Site)) [⟨27,6278308221812,0,43948157552684,[(43, 5370286934150)],[171,175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨28,6266455481208,0,43877041109060,[(171, 71116443624),(47, 6444344320980)],[175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,11852740604,0,94821924832,[(175, 43782219184228),(63, 7518401707810)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨30,6254602740604,0,50036821924832,[(175, 82969184228),(111, 7518401707810)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨31,0,0,0,[(239, 50036821924832),(191, 94821924832),(127, 8592459094640)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,71,79,87,95,103,111,119,127,171,175,191,239]⟩
def initial : Sparse.Cells := [(31, 264, 2452492600022388),(30, 66, -2042992735865852),(29, 66, 429136264134148),(28, 26, -809787185245940),(27, 6, -183993829055944),(26, 132, -376544022816212),(25, 24, -134338740633344),(24, 40, -1536098817722240),(23, 9, -332312623572103),(22, 28, -56685968396188),(21, 6, -32484920871978),(20, 11, -381418403972841),(19, 3, -100697376545049),(18, 40, -200150317722240),(17, 9, -70117123572103),(16, 20, -755106941271340),(15, 6, -216215550660844),(14, 6, -216215550660844),(13, 3, -102913951248331),(12, 1, -32561522981476),(11, 11, -56795403972841),(10, 3, -25784376545049),(9, 8, -281372928161012),(8, 2, -54379815580650),(7, 3, -100839609432297),(6, 1, -27225466012137),(5, 3, -100839609432297),(4, 1, -27225466012137),(3, 2, -64085875054935),(2, 1, -30460819170232),(1, 1, -27249171493345),(0, 1, -27261024233949)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,15,[]⟩,⟨3,17,[]⟩,⟨5,24,[]⟩,⟨7,22,[]⟩,⟨9,7,[]⟩,⟨11,0,[]⟩]
def batchB006 : List Choice := [⟨13,5,[]⟩,⟨15,4,[]⟩,⟨23,32,[1]⟩,⟨31,4,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨71,4,[]⟩,⟨79,0,[]⟩,⟨87,4,[]⟩,⟨95,1,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB006)⟩
end NOTTKernel.R03652

namespace NOTTKernel.R03652
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03652

namespace NOTTKernel.R03652
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03652

namespace NOTTKernel.R03652
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03652

namespace NOTTKernel.R03652
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03652

namespace NOTTKernel.R03652
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03652

namespace NOTTKernel.R03652
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB006)
end NOTTKernel.R03652

namespace NOTTKernel.R03652
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,7,43],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03652
