import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02532
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,7,5,127],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10027481096799,[],[[99409230672300000,4,4,5],[39505816482050000,7,5,6],[21022718406900000000,1,7],[1851744944614000000000,5,6,7],[1104744396867000,13,3,5,6],[34351371000000000,1,0],[34351371000000000,1,1],[34351371000000000,1,2],[34351371000000000,1,3],[34351371000000000,1,4],[34351371000000000,1,5],[34351371000000000,1,6]]⟩
def wire : List Int := (([8,2,-16595877804730,29,0,0,0,2126317800387,0,0,1,1,0,2122882663287,0,1,0,3435137100,2,1,1,2122882663287,0,1,0,3435137100,3,2,1,2191817446117,0,2,2,-137869565660,1,-137869565660,5,2,1,4953109539463,0,1,1,-5660453752352,7,3,1,5094414242223] ++ ([0,2,5,-423914108280,3,-8707790388318,9,2,1,1014703129320,0,1,1,2216359067934,11,3,1,1083637912150,0,2,9,-206804348490,3,3324538601901,13,3,1,3844930005496,0,2,9,-8490680628528,5,3324538601901,15,4,1,3986234708256,0,3,13,-565218811040,11,-11610387184424,7,4432718135868,19,3] ++ [1,1121920082365,0,1,3,3209692091256,23,4,1,4024516878471,0,2,19,-11610387184424,7,4279589455008,27,4,1,13740548398,0,2,19,4432718135868,11,4279589455008,31,5,1,2916337344504,0,3,27,-14512983980530,23,5540897669835,15,5349486818760,39,4,1,2184947171918,0,1,7,11637868281220,47,5])) ++ (([1,1076767637951,0,2,39,5540897669835,15,14547335351525,55,5,1,1115049808166,0,2,39,5349486818760,23,14547335351525,63,6,1,6870274199,0,3,55,6649077203802,47,6419384182512,31,17456802421830,69,3,1,5196766161340,0,1,5,-730969865631,71,4,1,5338070864100,0,2,69,-565218811040,7,-974626487508] ++ [77,4,1,4088586627373,0,2,69,4432718135868,13,-974626487508,79,5,1,4229891330133,0,3,77,-706523513800,71,5540897669835,15,-1218283109385,87,5,1,4268173500348,0,2,71,5349486818760,23,-1218283109385,95,6,1,3159993966381,0,3,87,6649077203802,79,6419384182512,31,-1461939731262,103,5,1,2428603793795]) ++ ([0,2,71,14547335351525,39,-1218283109385,111,6,1,1320424259828,0,3,103,6649077203802,79,17456802421830,47,-1461939731262,119,6,1,1358706430043,0,3,103,6419384182512,87,17456802421830,55,-1461939731262,127,7,1,250526896076,0,4,119,7757256737769,111,7489281546264,95,20366269492135,63,-1705596353139,255,8,1,0] ++ [0,1,127,2004215168608])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,255],29,255,-16595877804730,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2126317800387,0,9535016568321,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,255]⟩] (HAppend.hAppend [⟨1,2122882663287,0,9531581431221,[(0, 3435137100)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,255]⟩] [⟨2,2122882663287,0,10708695748018,[(0, 3435137100)],[2,3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,255]⟩])) (HAppend.hAppend [⟨3,2191817446117,0,10846565313678,[(2, -137869565660),(1, -137869565660)],[3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4953109539463,0,23472854840756,[(1, -5660453752352)],[5,7,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5094414242223,0,23896768949036,[(5, -423914108280),(3, -8707790388318)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,1014703129320,0,7315222363287,[(1, 2216359067934)],[9,11,13,15,27,31,47,63,77,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,1083637912150,0,7522026711777,[(9, -206804348490),(3, 3324538601901)],[11,15,27,31,47,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,3844930005496,0,20700119538466,[(9, -8490680628528),(5, 3324538601901)],[13,15,31,47,63,77,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3986234708256,0,21265338349506,[(13, -565218811040),(11, -11610387184424),(7, 4432718135868)],[15,31,47,63,79,95,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,1121920082365,0,7675155392637,[(3, 3209692091256)],[19,23,27,31,55,63,87,95,119,127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,4024516878471,0,21495031370796,[(19, -11610387184424),(7, 4279589455008)],[23,31,55,63,87,95,119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,13740548398,0,3242437256769,[(19, 4432718135868),(11, 4279589455008)],[27,31,63,95,127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,2916337344504,0,17755421237299,[(27, -14512983980530),(23, 5540897669835),(15, 5349486818760)],[31,63,95,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,2184947171918,0,12258900667816,[(7, 11637868281220)],[39,47,55,63,103,111,119,127,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,1076767637951,0,6718002997981,[(39, 5540897669835),(15, 14547335351525)],[47,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,1115049808166,0,6947696019271,[(39, 5349486818760),(23, 14547335351525)],[55,63,119,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,6870274199,0,298618815469,[(55, 6649077203802),(47, 6419384182512),(31, 17456802421830)],[63,127,255]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,5196766161340,0,30124690459159,[(5, -730969865631)],[69,71,77,79,87,95,103,111,119,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,5338070864100,0,30689909270199,[(69, -565218811040),(7, -974626487508)],[71,79,87,95,103,111,119,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨20,4088586627373,0,26243775622902,[(69, 4432718135868),(13, -974626487508)],[77,79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,4229891330133,0,26950299136702,[(77, -706523513800),(71, 5540897669835),(15, -1218283109385)],[79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,4268173500348,0,27218274328207,[(71, 5349486818760),(23, -1218283109385)],[87,95,119,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,3159993966381,0,22370484660743,[(87, 6649077203802),(79, 6419384182512),(31, -1461939731262)],[95,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨24,2428603793795,0,16142573918674,[(71, 14547335351525),(39, -1218283109385)],[103,111,119,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,1320424259828,0,9493496714872,[(103, 6649077203802),(79, 17456802421830),(47, -1461939731262)],[111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,1358706430043,0,9761471906377,[(103, 6419384182512),(87, 17456802421830),(55, -1461939731262)],[119,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,250526896076,0,2004215168608,[(119, 7757256737769),(111, 7489281546264),(95, 20366269492135),(63, -1705596353139)],[127,255]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨28,0,0,0,[(127, 2004215168608)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127]⟩
def initial : Sparse.Cells := [(28, 136, 356062927299259),(27, 136, 83489664368571),(26, 24, -150305752391763),(25, 33, -208290478408310),(24, 7, -84130899180528),(23, 42, -736486222005616),(22, 9, -195695710661910),(21, 15, -331429766035356),(20, 3, -62295523171066),(19, 4, -100025980330655),(18, 1, -22983866285613),(17, 37, -47024589162435),(16, 8, -60830535773283),(15, 11, -85044052902608),(14, 3, -38639410927818),(13, 18, -339178287717532),(12, 5, -46731470858272),(11, 5, -110976262059370),(10, 2, -27041240284068),(9, 8, -179406017796495),(8, 2, -41795122046305),(7, 3, -41394435210964),(6, 1, -14376083599696),(5, 3, -73553015771478),(4, 1, -22252896419982),(3, 2, -33460624466580),(2, 1, -16592442667630),(1, 1, -16592442667630),(0, 1, -16595877804730)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,18,[]⟩,⟨3,12,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,8,[]⟩,⟨11,8,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,8,[]⟩,⟨23,0,[]⟩,⟨27,3,[]⟩,⟨31,2,[]⟩,⟨39,4,[]⟩,⟨47,2,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R02532

namespace NOTTKernel.R02532
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02532

namespace NOTTKernel.R02532
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02532

namespace NOTTKernel.R02532
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02532

namespace NOTTKernel.R02532
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02532

namespace NOTTKernel.R02532
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R02532

namespace NOTTKernel.R02532
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,7,5,127],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02532
