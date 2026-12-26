import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01901
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,5,7,71],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10015424416585,[],[[185160715701400000,0,5,6],[123518288143300000,4,3,4],[191485468424400000,4,4,5],[259452648705400000,4,5,6],[19167827363170000000,1,7],[488974106012000000000,5,6,7],[19280520730000000,1,0],[19280520730000000,1,1],[19280520730000000,1,2],[19280520730000000,1,3],[19280520730000000,1,4],[19280520730000000,1,5],[19280520730000000,1,6]]⟩
def wire : List Int := ((([8,2,-16397247283910,37,0,0,0,1930279100824,0,0,1,1,0,2018272362520,0,1,0,-87993261696,2,1,1,2157673783533,0,1,0,-227394682709,3,2,1,2245667045229,0,2,2,-175986523392,1,-454789365418,5,2,1,2344627259718,0,1,1,-652709794396,7,3,1,3249877576697] ++ [0,2,5,-2715750950937,3,-3012631594404,9,2,1,691240115246,0,1,1,2654064494548,11,3,1,918634797955,0,2,9,-682184048127,3,3981096741822,13,3,1,1017595012444,0,2,9,-979064691594,5,3981096741822,15,4,1,1922845329423,0,3,13,-3621001267916,11,-4016842125872,7,5308128989096,18,2]) ++ ([1,1246751193868,0,1,2,1821845179330,19,3,1,1334744455564,0,2,18,-263979785088,3,2732767768995,23,4,1,2338954987032,0,2,19,-4016842125872,7,3643690358660,27,4,1,7712208290,0,2,19,5308128989096,11,3643690358660,31,5,1,1011922739758,0,3,27,-5021052657340,23,6635161236370,15,4554612948325] ++ [37,3,1,1334744455565,0,1,5,3029648412459,39,4,1,2239994772544,0,2,37,-3621001267916,7,4039531216612,45,4,1,7712208291,0,2,37,5308128989096,13,4039531216612,47,5,1,912962525270,0,3,45,-4526251584895,39,6635161236370,15,5049414020765,55,5,1,1329072182879,0,2,39,4554612948325])) ++ (([23,5049414020765,63,6,1,2039935605,0,3,55,7962193483644,47,5465535537990,31,6059296824918,71,4,1,4675646271397,0,1,7,-3851467621786,79,5,1,3348614024123,0,2,71,6635161236370,15,-5277236316486,87,5,1,3764723681732,0,2,71,4554612948325,23,-5277236316486,95,6,1,2437691434458,0,3] ++ [87,7962193483644,79,5465535537990,31,-6703005011186,103,5,1,3665763467244,0,2,71,5049414020765,39,-7128843473500,111,6,1,2338731219970,0,3,103,7962193483644,79,6059296824918,47,-8554612168200,119,6,1,2754840877579,0,3,103,5465535537990,87,6059296824918,55,-8554612168200,127,7,1,1427808630305,0,4,119,9289225730918]) ++ ([111,6376458127655,95,7069179629071,63,-9980380862900,199,5,1,3247837641092,0,1,71,7139043151525,207,6,1,1920805393818,0,2,199,7962193483644,79,8566851781830,215,6,1,2336915051427,0,2,199,5465535537990,87,8566851781830,223,7,1,1009882804153,0,3,215,9289225730918,207,6376458127655,95,9994660412135,231,6] ++ [1,2237954836939,0,2,199,6059296824918,103,8566851781830,239,7,1,910922589665,0,3,231,9289225730918,207,7069179629071,111,9994660412135,247,7,1,1327032247274,0,3,231,6376458127655,215,7069179629071,119,9994660412135,255,8,1,0,0,4,247,10616257978192,239,7287380717320,223,8079062433224,127,11422469042440])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,71,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255],37,255,-16397247283910,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1930279100824,0,8007909890503,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,71,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩] [⟨1,2018272362520,0,8095903152199,[(0, -87993261696)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,71,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩]) (HAppend.hAppend [⟨2,2157673783533,0,9346326730456,[(0, -227394682709)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩] [⟨3,2245667045229,0,10105119447600,[(2, -175986523392),(1, -454789365418)],[3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2344627259718,0,10402000091069,[(1, -652709794396)],[5,7,13,15,23,31,37,39,45,47,55,63,71,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3249877576697,0,17265166727391,[(5, -2715750950937),(3, -3012631594404)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,691240115246,0,5441838657651,[(1, 2654064494548)],[9,11,13,15,27,31,45,47,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,918634797955,0,6124022705778,[(9, -682184048127),(3, 3981096741822)],[11,15,27,31,47,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1017595012444,0,6420903349247,[(9, -979064691594),(5, 3981096741822)],[13,15,31,45,47,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,1922845329423,0,11957037738295,[(13, -3621001267916),(11, -4016842125872),(7, 5308128989096)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 2 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,1246751193868,0,7524481551126,[(2, 1821845179330)],[18,19,23,27,31,55,63,87,95,119,127,215,223,247,255]⟩] [⟨11,1334744455564,0,7788461336214,[(18, -263979785088),(3, 2732767768995)],[19,23,27,31,55,63,87,95,119,127,215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,2338954987032,0,14136546240828,[(19, -4016842125872),(7, 3643690358660)],[23,31,55,63,87,95,119,127,215,223,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,7712208290,0,2480332347118,[(19, 5308128989096),(11, 3643690358660)],[27,31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,1011922739758,0,7501385004458,[(27, -5021052657340),(23, 6635161236370),(15, 4554612948325)],[31,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨15,1334744455565,0,7689501121731,[(5, 3029648412459)],[37,39,45,47,55,63,103,111,119,127,231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,2239994772544,0,13542784953900,[(37, -3621001267916),(7, 4039531216612)],[39,47,55,63,103,111,119,127,231,239,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨17,7712208291,0,2381372132635,[(37, 5308128989096),(13, 4039531216612)],[45,47,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨18,912962525270,0,6907623717530,[(45, -4526251584895),(39, 6635161236370),(15, 5049414020765)],[47,63,111,127,239,255]⟩] (List.replicate 7 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨19,1329072182879,0,9404281663184,[(39, 4554612948325),(23, 5049414020765)],[55,63,119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,2039935605,0,1442088179540,[(55, 7962193483644),(47, 5465535537990),(31, 6059296824918)],[63,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,4675646271397,0,29457796981560,[(7, -3851467621786)],[71,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨22,3348614024123,0,22923412128221,[(71, 6635161236370),(15, -5277236316486)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,3764723681732,0,25935139945972,[(71, 4554612948325),(23, -5277236316486)],[87,95,119,127,215,223,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨24,2437691434458,0,18073722845359,[(87, 7962193483644),(79, 5465535537990),(31, -6703005011186)],[95,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨25,3665763467244,0,25143458230068,[(71, 5049414020765),(39, -7128843473500)],[103,111,119,127,231,239,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨26,2338731219970,0,17282041129455,[(103, 7962193483644),(79, 6059296824918),(47, -8554612168200)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,2754840877579,0,20610918390327,[(103, 5465535537990),(87, 6059296824918),(55, -8554612168200)],[119,127,247,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,1427808630305,0,11422469042440,[(119, 9289225730918),(111, 6376458127655),(95, 7069179629071),(63, -9980380862900)],[127,255]⟩]) (HAppend.hAppend (List.replicate 71 (default : Site)) [⟨29,3247837641092,0,22318753830035,[(71, 7139043151525)],[199,207,215,223,231,239,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨30,1920805393818,0,14356560346391,[(199, 7962193483644),(79, 8566851781830)],[207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨31,2336915051427,0,17368288164142,[(199, 5465535537990),(87, 8566851781830)],[215,223,247,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨32,1009882804153,0,8079062433224,[(215, 9289225730918),(207, 6376458127655),(95, 9994660412135)],[223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨33,2237954836939,0,16576606448238,[(199, 6059296824918),(103, 8566851781830)],[231,239,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨34,910922589665,0,7287380717320,[(231, 9289225730918),(207, 7069179629071),(111, 9994660412135)],[239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨35,1327032247274,0,10616257978192,[(231, 6376458127655),(215, 7069179629071),(119, 9994660412135)],[247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨36,0,0,0,[(247, 10616257978192),(239, 7287380717320),(223, 8079062433224),(127, 11422469042440)],[255]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,71,79,87,95,103,111,119,127,199,207,215,223,231,239,247]⟩
def initial : Sparse.Cells := [(36, 315, 458806571149666),(35, 48, -319015979906719),(34, 57, -308310219546200),(33, 10, -121382533348251),(32, 66, -371605270283594),(31, 12, -149513206059046),(30, 14, -156368062993771),(29, 3, -49756896291565),(28, 144, -1645276705658421),(27, 26, -456576148040334),(26, 33, -552244188920807),(25, 7, -149771490004250),(24, 40, -666251540274363),(23, 9, -193254582417921),(22, 11, -224733116753268),(21, 3, -71174025746140),(20, 45, -255797861971740),(19, 10, -120796374126355),(18, 15, -171808019099895),(17, 3, -28688204846055),(16, 4, -65230332426405),(15, 1, -14108301927543),(14, 20, -245984373150140),(13, 6, -56778266408730),(12, 6, -104080977617840),(11, 3, -43341899435422),(10, 1, -14802796787289),(9, 8, -131246684184350),(8, 2, -27967094340832),(7, 3, -40291825016576),(6, 1, -13831176051058),(5, 3, -59619622880782),(4, 1, -17137950340002),(3, 2, -33740658401035),(2, 1, -16624641966619),(1, 1, -16485240545606),(0, 1, -16397247283910)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,93,[]⟩]
def batchB001 : List Choice := [⟨3,61,[]⟩]
def batchB002 : List Choice := [⟨5,56,[]⟩,⟨7,16,[]⟩]
def batchB004 : List Choice := [⟨9,109,[]⟩]
def batchB005 : List Choice := [⟨11,33,[]⟩,⟨13,33,[]⟩,⟨15,12,[]⟩]
def batchB008 : List Choice := [⟨18,46,[]⟩,⟨19,31,[]⟩,⟨23,10,[]⟩]
def batchB011 : List Choice := [⟨27,13,[]⟩,⟨31,4,[]⟩,⟨37,26,[]⟩,⟨39,10,[]⟩,⟨45,13,[]⟩,⟨47,4,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨199,0,[]⟩,⟨207,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨231,0,[]⟩]
def batchB032 : List Choice := [⟨239,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB004)) (HAppend.hAppend (HAppend.hAppend batchB005 batchB008) (HAppend.hAppend batchB011 batchB032)))⟩
end NOTTKernel.R01901

namespace NOTTKernel.R01901
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01901

namespace NOTTKernel.R01901
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01901

namespace NOTTKernel.R01901
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01901

namespace NOTTKernel.R01901
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01901

namespace NOTTKernel.R01901
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01901

namespace NOTTKernel.R01901
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01901

namespace NOTTKernel.R01901
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB004P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(18014398509481984, 17, 1405027115889118962224423031648106823715158084488074949404486457365137208044476165223655074457523145788757080174350613144168734728585710902854473249405739590209444214588711871224872930255060888742265091755991290422437680415567438592264904620417906267207993543641285072754916827792257438550453273550627402232036933822671702842942006322520888459287578803206506698799688973022128356304055464997113994841588687835826027988517025854893658519267751177342805601498281042259289584805006838480906694381746043395688942974256803402196656628212788687338815261165832846819682016945778404563547944911881519060891887927332)] 9 19504661379466276369296545801)]
theorem rootB004 : Sparse.beginGate view 9 = some sB004P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB004P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(18014398509481984, 17, 1405027115889118962224423031648106823715158084488074949404486457365137208044476165223655074457523145788757080174350613144168734728585710902854473249405739590209444214588711871224872930255060888742265091755991290422437680415567438592264904620417906267207993543641285072754916827792257438550453273550627402232036933822671702842942006322520888459287578803206506698799688973022128356304055464997113994841588687835826027988517025854893658519267751177342805601498281042259289584805006838480906694381746043395688942974256803402196656628212788687338815261165832846819682016945778404563547944911881519060891887927332)] 3 264337453)]
theorem passB004P00000_1 : Sparse.Segment view sB004P00000_0 0 [] sB004P00000_1 96 :=
  FilterStep.segment view sB004P00000_0 0 [] sB004P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB004P00000_2 : Sparse.Segment view sB004P00000_1 96 [] [] 109 :=
  FilterStep.segment view sB004P00000_1 96 [] [] 13 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R01901

namespace NOTTKernel.R01901
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 9 rootB004 (Sparse.join passB004P00000_1 passB004P00000_2)
end NOTTKernel.R01901

namespace NOTTKernel.R01901
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01901

namespace NOTTKernel.R01901
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01901

namespace NOTTKernel.R01901
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01901

namespace NOTTKernel.R01901
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB032 : batchB032.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01901

namespace NOTTKernel.R01901
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB004)) (Sparse.both (Sparse.both passB005 passB008) (Sparse.both passB011 passB032)))
end NOTTKernel.R01901

namespace NOTTKernel.R01901
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,5,7,71],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01901
