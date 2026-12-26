import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02255
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,5,5,103],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10030325802110,[],[[144421814610100000,4,4,5],[207875116915000000000,5,2,5],[37457130593700000,7,5,6],[20966143726930000000,1,7],[1652889411940000000000,5,6,7],[856480618243000,13,3,5,6],[37907252640000000,1,0],[37907252640000000,1,1],[37907252640000000,1,2],[37907252640000000,1,3],[37907252640000000,1,4],[37907252640000000,1,5],[37907252640000000,1,6]]⟩
def wire : List Int := ((([8,2,-16788244355940,36,0,0,0,2123149449538,0,0,1,1,0,2327233841189,0,1,0,-204084391651,2,1,1,2119358724274,0,1,0,3790725264,3,2,1,2428582196962,0,2,2,-618446945376,1,-202696711546,5,2,1,4596718355979,0,1,1,-4538969029580,7,3,1,4698066711752] ++ [0,2,5,-304045067319,3,-6808453544370,9,2,1,1466962497682,0,1,1,1720542687014,11,3,1,1568310853455,0,2,9,-304045067319,3,2580814030521,13,3,1,3736447012472,0,2,9,-6808453544370,5,2580814030521,15,4,1,3837795368245,0,3,13,-405393423092,11,-9077938059160,7,3441085374028,19,3]) ++ ([1,875434244561,0,1,3,4659443857203,23,4,1,3144918759351,0,2,19,-9077938059160,7,6212591809604,27,4,1,15162901054,0,2,19,3441085374028,11,6212591809604,31,5,1,2284647415844,0,3,27,-11347422573950,23,4301356717535,15,7765739762005,37,3,1,2319652390662,0,1,5,6831197895951,39,4] ++ [1,2421000746435,0,2,37,-405393423092,7,9108263861268,45,4,1,1459381047155,0,2,37,3441085374028,13,9108263861268,47,5,1,1560729402928,0,3,45,-506741778865,39,4301356717535,15,11385329826585,55,5,1,867852794034,0,2,39,7765739762005,23,11385329826585,63,6,1,7581450527,0,3,55,5161628061042])) ++ (([47,9318887714406,31,13662395791902,69,3,1,5032861866205,0,1,5,-1308430530678,71,4,1,5134210221978,0,2,69,-405393423092,7,-1744574040904,77,4,1,4172590522698,0,2,69,3441085374028,13,-1744574040904,79,5,1,4273938878471,0,3,77,-506741778865,71,4301356717535,15,-2180717551130,87,5,1,3581062269577] ++ [0,2,71,7765739762005,23,-2180717551130,95,6,1,2720790926070,0,3,87,5161628061042,79,9318887714406,31,-2616861061356,101,4,1,2755795900888,0,2,69,9108263861268,37,-1744574040904,103,5,1,2857144256661,0,3,101,-506741778865,71,11385329826585,39,-2180717551130,109,5,1,1895524557381,0,3,101,4301356717535]) ++ ([77,11385329826585,45,-2180717551130,111,6,1,1996872913154,0,4,109,-608090134638,103,5161628061042,79,13662395791902,47,-2616861061356,119,6,1,1303996304260,0,3,103,9318887714406,87,13662395791902,55,-2616861061356,127,7,1,443724960753,0,4,119,6021899404549,111,10872035666807,95,15939461757219,63,-3053004571582,231,6,1,2413419295908] ++ [0,1,103,2662349764518,239,7,1,1553147952401,0,2,231,6021899404549,111,3106074725271,247,7,1,860271343507,0,2,231,10872035666807,119,3106074725271,255,8,1,0,0,3,247,6882170748056,239,12425183619208,127,3549799686024])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,69,71,77,79,87,95,101,103,109,111,119,127,231,239,247,255],36,255,-16788244355940,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2123149449538,0,10236773370042,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,69,71,77,79,87,95,101,103,109,111,119,127,231,239,247,255]⟩] [⟨1,2327233841189,0,10440857761693,[(0, -204084391651)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,69,71,77,79,87,95,101,103,109,111,119,127,231,239,247,255]⟩]) (HAppend.hAppend [⟨2,2119358724274,0,10293850618249,[(0, 3790725264)],[2,3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩] [⟨3,2428582196962,0,10912297563625,[(2, -618446945376),(1, -202696711546)],[3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4596718355979,0,19581224319962,[(1, -4538969029580)],[5,7,13,15,23,31,37,39,45,47,55,63,69,71,77,79,87,95,101,103,109,111,119,127,231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4698066711752,0,22532426798757,[(5, -304045067319),(3, -6808453544370)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1466962497682,0,8720315074679,[(1, 1720542687014)],[9,11,13,15,27,31,45,47,63,77,79,95,109,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1568310853455,0,9024360141998,[(9, -304045067319),(3, 2580814030521)],[11,15,27,31,47,63,79,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3736447012472,0,18417204911251,[(9, -6808453544370),(5, 2580814030521)],[13,15,31,45,47,63,77,79,95,109,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3837795368245,0,21201012655433,[(13, -405393423092),(11, -9077938059160),(7, 3441085374028)],[15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,875434244561,0,6252853706422,[(3, 4659443857203)],[19,23,27,31,55,63,87,95,119,127,247,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨11,3144918759351,0,17043753002069,[(19, -9077938059160),(7, 6212591809604)],[23,31,55,63,87,95,119,127,247,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,15162901054,0,2811768332394,[(19, 3441085374028),(11, 6212591809604)],[27,31,63,95,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,2284647415844,0,14159190906344,[(27, -11347422573950),(23, 4301356717535),(15, 7765739762005)],[31,63,95,127,255]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,2319652390662,0,12750026424011,[(5, 6831197895951)],[37,39,45,47,55,63,101,103,109,111,119,127,231,239,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨15,2421000746435,0,13424162937489,[(37, -405393423092),(7, 9108263861268)],[39,47,55,63,103,111,119,127,231,239,247,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,1459381047155,0,9308941049983,[(37, 3441085374028),(13, 9108263861268)],[45,47,63,109,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨17,1560729402928,0,9815682828848,[(45, -506741778865),(39, 4301356717535),(15, 11385329826585)],[47,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,867852794034,0,5658423175484,[(39, 7765739762005),(23, 11385329826585)],[55,63,119,127,247,255]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,7581450527,0,496795114442,[(55, 5161628061042),(47, 9318887714406),(31, 13662395791902)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨20,5032861866205,0,27223365796996,[(5, -1308430530678)],[69,71,77,79,87,95,101,103,109,111,119,127,231,239,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,5134210221978,0,30275916631564,[(69, -405393423092),(7, -1744574040904)],[71,79,87,95,103,111,119,127,231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨22,4172590522698,0,25199075044778,[(69, 3441085374028),(13, -1744574040904)],[77,79,95,109,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨23,4273938878471,0,28084231144733,[(77, -506741778865),(71, 4301356717535),(15, -2180717551130)],[79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,3581062269577,0,23234094882475,[(71, 7765739762005),(23, -2180717551130)],[87,95,119,127,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,2720790926070,0,19489261443243,[(87, 5161628061042),(79, 9318887714406),(31, -2616861061356)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨26,2755795900888,0,18115101935728,[(69, 9108263861268),(37, -1744574040904)],[101,103,109,111,119,127,231,239,247,255]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨27,2857144256661,0,18890586804979,[(101, -506741778865),(71, 11385329826585),(39, -2180717551130)],[103,111,119,127,231,239,247,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨28,1895524557381,0,13813745218193,[(101, 4301356717535),(77, 11385329826585),(45, -2180717551130)],[109,111,127,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨29,1996872913154,0,14421835352831,[(109, -608090134638),(103, 5161628061042),(79, 13662395791902),(47, -2616861061356)],[111,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨30,1303996304260,0,9571699090573,[(103, 9318887714406),(87, 13662395791902),(55, -2616861061356)],[119,127,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨31,443724960753,0,3549799686024,[(119, 6021899404549),(111, 10872035666807),(95, 15939461757219),(63, -3053004571582)],[127,255]⟩] (List.replicate 103 (default : Site))) (HAppend.hAppend [⟨32,2413419295908,0,17754206414863,[(103, 2662349764518)],[231,239,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨33,1553147952401,0,12425183619208,[(231, 6021899404549),(111, 3106074725271)],[239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨34,860271343507,0,6882170748056,[(231, 10872035666807),(119, 3106074725271)],[247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨35,0,0,0,[(247, 6882170748056),(239, 12425183619208),(127, 3549799686024)],[255]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,69,71,77,79,87,95,101,103,109,111,119,127,231,239,247]⟩
def initial : Sparse.Cells := [(35, 256, 755463777598878),(34, 38, -124455052326520),(33, 58, -442017861677819),(32, 10, -124107572690434),(31, 160, -228214396500815),(30, 28, -196037928611744),(29, 48, -527220869845883),(28, 8, -91951312610749),(27, 10, -150731070335614),(26, 2, -30176138368705),(25, 42, -658642261470126),(24, 9, -173216963508412),(23, 15, -338022446388432),(22, 3, -63918514367226),(21, 4, -98529019822072),(20, 1, -22839728307849),(19, 42, -78015433703924),(18, 9, -64688584486692),(17, 15, -158950621002594),(16, 3, -34073210136253),(15, 4, -57830877688927),(14, 1, -14700099881220),(13, 18, -286537320734342),(12, 5, -44771221245958),(11, 5, -94847314978710),(10, 2, -25279038320783),(9, 8, -173814373323639),(8, 2, -41030723351597),(7, 3, -45012129102043),(6, 1, -15271786060577),(5, 3, -70050175968419),(4, 1, -21531297777171),(3, 2, -34597926035189),(2, 1, -16784453630676),(1, 1, -16992328747591),(0, 1, -16788244355940)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,18,[]⟩,⟨3,12,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,14,[]⟩,⟨11,8,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,8,[]⟩,⟨23,4,[]⟩,⟨27,3,[]⟩,⟨31,2,[]⟩,⟨37,6,[]⟩,⟨39,4,[]⟩]
def batchB014 : List Choice := [⟨45,3,[]⟩,⟨47,2,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨101,0,[]⟩,⟨103,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨231,0,[]⟩,⟨239,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB014)⟩
end NOTTKernel.R02255

namespace NOTTKernel.R02255
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02255

namespace NOTTKernel.R02255
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02255

namespace NOTTKernel.R02255
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02255

namespace NOTTKernel.R02255
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02255

namespace NOTTKernel.R02255
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB014 : batchB014.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02255

namespace NOTTKernel.R02255
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB014)
end NOTTKernel.R02255

namespace NOTTKernel.R02255
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,5,5,103],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02255
