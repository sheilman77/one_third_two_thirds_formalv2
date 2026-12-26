import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01145
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,31,47],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002138845248,[],[[387066181803000000,0,3,4],[316012298634500000,0,6,7],[163834627411300000,0,7,8],[43642270907000000,4,1,2],[26995704671500000,4,7,8],[31224458286350000000,26,8,20,177],[2376494720000000,1,0],[2376494720000000,1,1],[2376494720000000,1,2],[2376494720000000,1,3],[2376494720000000,1,4],[2376494720000000,1,5],[2376494720000000,1,6],[2376494720000000,1,7],[2376494720000000,1,8]]⟩
def wire : List Int := (([9,4,-8158510136331,29,0,0,0,658399584192,0,0,1,1,1,689933507941,0,1,0,-31533923749,2,1,1,189967652430,0,1,0,468431931762,3,2,1,221501576179,0,2,2,-63067847498,1,936863863524,5,2,1,1094346994319,0,1,1,-808826972756,7,3,1,625915062557] ++ ([0,2,5,1405295795286,3,-1213240459134,9,2,1,689695858469,0,1,1,475298944,11,3,1,221263926707,0,2,9,1405295795286,3,712948416,13,3,1,1094109344847,0,2,9,-1213240459134,5,712948416,15,4,1,625677413085,0,3,13,1873727727048,11,-1617653945512,7,950597888,23,4] ++ [1,625677413085,0,1,7,3871612415918,31,5,1,645092636614,0,2,23,-97076117645,15,-97076117645,39,4,1,625677413085,0,1,7,950597888,47,5,1,645092636614,0,2,39,-97076117645,15,-97076117645,55,5,1,625439763613,0,2,39,3871850065390,23,1188247360,63,6,1,664507860143])) ++ ([0,3,55,-234408579180,47,-116491341174,31,-116491341174,87,5,1,625439763613,0,1,23,1188247360,95,6,1,644854987142,0,2,87,-116491341174,31,1425896832,119,6,1,625202114141,0,2,87,1425896832,55,1425896832,127,7,1,664270210671,0,3,119,-273476675710,95,-135906564703,63,1663546304] ++ ([159,6,1,355245067427,0,1,31,4899208401467,191,7,1,374660290956,0,2,159,-135906564703,63,5189055970654,223,7,1,355007417955,0,2,159,1663546304,95,2028932984309,255,8,1,374422641484,0,3,223,-155321788232,191,1901195776,127,2318780553496,303,6,1,270669995130,0,1,47,3884882123017] ++ [319,7,1,290085218659,0,2,303,-135906564703,63,4259304764501,383,8,1,289847569187,0,2,319,1901195776,127,4633727405985,447,8,1,237649472,0,2,319,5478903539841,191,2995381131872,511,9,1,0,0,3,447,2138845248,383,2608628122683,255,3369803773356])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,303,319,383,447,511],29,511,-8158510136331,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,658399584192,0,3936187835788,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,303,319,383,447,511]⟩] (HAppend.hAppend [⟨1,689933507941,0,4467687615048,[(0, -31533923749)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,303,319,383,447,511]⟩] [⟨2,189967652430,0,3467755904026,[(0, 468431931762)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,303,319,383,447,511]⟩])) (HAppend.hAppend [⟨3,221501576179,0,3530823751524,[(2, -63067847498),(1, 936863863524)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1094346994319,0,6554011141794,[(1, -808826972756)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,303,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,625915062557,0,5148715346508,[(5, 1405295795286),(3, -1213240459134)],[7,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,303,319,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,689695858469,0,4935406598394,[(1, 475298944)],[9,11,13,15,31,47,63,95,127,159,191,223,255,303,319,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,221263926707,0,3530110803108,[(9, 1405295795286),(3, 712948416)],[11,15,31,47,63,95,127,159,191,223,255,303,319,383,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,1094109344847,0,7021492475668,[(9, -1213240459134),(5, 712948416)],[13,15,31,47,63,95,127,159,191,223,255,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,625677413085,0,5147764748620,[(13, 1873727727048),(11, -1617653945512),(7, 950597888)],[15,31,47,63,95,127,159,191,223,255,303,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,625677413085,0,5128111875619,[(7, 3871612415918)],[23,31,55,63,87,95,119,127,159,191,223,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,645092636614,0,5244840866265,[(23, -97076117645),(15, -97076117645)],[31,63,95,127,159,191,223,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,625677413085,0,5476680414337,[(7, 950597888)],[39,47,55,63,119,127,191,255,303,319,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,645092636614,0,5573756531982,[(39, -97076117645),(15, -97076117645)],[47,63,127,191,255,303,319,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,625439763613,0,5416533547974,[(39, 3871850065390),(23, 1188247360)],[55,63,119,127,191,255,319,383,447,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,664507860143,0,5690247873156,[(55, -234408579180),(47, -116491341174),(31, -116491341174)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨16,625439763613,0,5126923628259,[(23, 1188247360)],[87,95,119,127,223,255,383,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,644854987142,0,5243414969433,[(87, -116491341174),(31, 1425896832)],[95,127,223,255,383,511]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,625202114141,0,5415107651142,[(87, 1425896832),(55, 1425896832)],[119,127,255,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,664270210671,0,5688584326852,[(119, -273476675710),(95, -135906564703),(63, 1663546304)],[127,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,355245067427,0,2861613412417,[(31, 4899208401467)],[159,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,374660290956,0,2997519977120,[(159, -135906564703),(63, 5189055970654)],[191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,355007417955,0,3214481985124,[(159, 1663546304),(95, 2028932984309)],[223,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,374422641484,0,3369803773356,[(223, -155321788232),(191, 1901195776),(127, 2318780553496)],[255,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨24,270669995130,0,2474622753756,[(47, 3884882123017)],[303,319,383,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,290085218659,0,2610529318459,[(303, -135906564703),(63, 4259304764501)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,289847569187,0,2608628122683,[(319, 1901195776),(127, 4633727405985)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨27,237649472,0,2138845248,[(319, 5478903539841),(191, 2995381131872)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨28,0,0,0,[(447, 2138845248),(383, 2608628122683),(255, 3369803773356)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,303,319,383,447]⟩
def initial : Sparse.Cells := [(28, 283, 78643262402934),(27, 78, 107488493746511),(26, 90, -242574531928543),(25, 39, -135905608369810),(24, 11, -49676842167233),(23, 115, -408741494321788),(22, 25, -93024236499830),(21, 39, -87103000080486),(20, 11, -26907267650193),(19, 51, -343063167899232),(18, 9, -40211108172333),(17, 14, -94540329639307),(16, 3, -13407980414607),(15, 28, -203994327396872),(14, 6, -26815960829214),(13, 11, -92410545520420),(12, 3, -25023530610777),(11, 11, -80798560066330),(10, 3, -13411545156687),(9, 8, -66319177615548),(8, 2, -18400967304690),(7, 3, -21789173317641),(6, 1, -8189568761136),(5, 3, -25026382404441),(4, 1, -8998871032836),(3, 2, -15006326248623),(2, 1, -7690078204569),(1, 1, -8190044060080),(0, 1, -8158510136331)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,96,[]⟩]
def batchB001 : List Choice := [⟨2,132,[]⟩]
def batchB002 : List Choice := [⟨3,61,[]⟩]
def batchB003 : List Choice := [⟨5,46,[]⟩,⟨7,30,[]⟩]
def batchB005 : List Choice := [⟨9,63,[]⟩]
def batchB006 : List Choice := [⟨11,43,[]⟩,⟨13,32,[]⟩]
def batchB008 : List Choice := [⟨15,24,[]⟩,⟨23,8,[]⟩,⟨31,7,[]⟩,⟨39,13,[]⟩,⟨47,7,[]⟩,⟨55,4,[]⟩,⟨63,3,[]⟩,⟨87,5,[]⟩,⟨95,4,[]⟩,⟨119,2,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,1,[]⟩,⟨255,0,[]⟩]
def batchB023 : List Choice := [⟨303,6,[]⟩,⟨319,2,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB003)) (HAppend.hAppend (HAppend.hAppend batchB005 batchB006) (HAppend.hAppend batchB008 batchB023)))⟩
end NOTTKernel.R01145

namespace NOTTKernel.R01145
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01145

namespace NOTTKernel.R01145
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01145

namespace NOTTKernel.R01145
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01145

namespace NOTTKernel.R01145
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01145

namespace NOTTKernel.R01145
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(9007199254740992, 24, 326389151221456733476075361570778006781078310005936514676699398649176352235378002589446101620794934179905014904907612994763791358251815995048459797022462110816196635977715298322670205565324639829617868985088808209821970423393730132318406770924324064410080341693604178010149922352046794208672946065907944817437063145056419634127559377935912629592590462166218588542722254378916324824346587084936270180632442468371120319636181060482634928380061504441879765364268285192072589146510385137710124812778638551569152161833679890852802889012942672290879765425291127581083685890557757133564036862879033764614315273836329336218492701621155227429996365400339612062766940813281704466212709746566491677321804495704344370118327427683553625795944024970905366770207502268942315146803049122646188365521468262759190375691427461945535818167470289875805551272165404)] 19 128212766703307039751743022800845785342230300541825286007691266)]
theorem rootB001 : Sparse.beginGate view 2 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(18014398509481984, 16, 213591438100764179718860167289602849903734290005414529014421085166067881044805352650953084412241307125759888148927307077409299135402207183356824298068942185533042843776517918494502861701787496819198704069140057310768914918447887524588022182737814821737541751734507478968234352026185697239877408690339325147078100137181660712916347330831334782721655953391043183603279576243542095014420267765247160107730628134980145726407896312524618481521395747926374006130337304196356665408462976604906239317081300440340208693942573195818504459045453285722050274011291768610794621386780)] 6 11498517772741244975),(Sparse.frame 127 [(9007199254740992, 24, 326389151221456733476075361570778006781078310005936514676699398649176352235378002589446101620794934179905014904907612994763791358251815995048459797022462110816196635977715298322670205565324639829617868985088808209821970423393730132318406770924324064410080341693604178010149922352046794208672946065907944817437063145056419634127559377935912629592590462166218588542722254378916324824346587084936270180632442468371120319636181060482634928380061504441879765364268285192072589146510385137710124812778638551569152161833679890852802889012942672290879765425291127581083685890557757133564036862879033764614315273836329336218492701621155227429996365400339612062766940813281704466212709746566491677321804495704344370118327427683553625795944024970905366770207502268942315146803049122646188365521468262759190375691427461945535818167470289875805551272165404)] 15 7288052001019141229775358556301272605095977072655)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 [] sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 [] sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 [] [] 132 :=
  FilterStep.segment view sB001P00000_1 96 [] [] 36 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R01145

namespace NOTTKernel.R01145
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R01145

namespace NOTTKernel.R01145
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01145

namespace NOTTKernel.R01145
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01145

namespace NOTTKernel.R01145
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01145

namespace NOTTKernel.R01145
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01145

namespace NOTTKernel.R01145
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01145

namespace NOTTKernel.R01145
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB023 : batchB023.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01145

namespace NOTTKernel.R01145
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB003)) (Sparse.both (Sparse.both passB005 passB006) (Sparse.both passB008 passB023)))
end NOTTKernel.R01145

namespace NOTTKernel.R01145
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,31,47],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01145
