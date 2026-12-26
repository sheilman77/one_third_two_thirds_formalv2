import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06242
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,39],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002595024119,[],[[36767245263500000,0,3,4],[774613968975500000,0,4,5],[80220002126300000,4,1,2],[12292339996200000,4,3,4],[759736428280000,7,4,5],[1892907389400000,4,6,7],[866161719662000000,27,8688],[3243780150000000,1,0],[3243780150000000,1,1],[3243780150000000,1,2],[3243780150000000,1,3],[3243780150000000,1,4],[3243780150000000,1,5],[3243780150000000,1,6],[3243780150000000,1,7]]⟩
def wire : List Int := (([8,6,-9855546349225,23,0,0,0,927156905324,-5196970317972,0,1,1,0,994181512375,-5196970317972,1,0,-67024607051,2,1,1,66232344499,0,1,0,860924560825,3,2,1,133256951550,0,2,2,-134049214102,1,1721849121650,5,2,1,1737656994076,-5196970317972,1,1,-1486950963402,7,3,1,904564505694] ++ [0,2,5,2499277465146,3,-2313922662432,9,2,1,861984910881,-5196970317972,1,1,264393202988,11,3,1,1060350056,0,2,9,2582773682475,3,396589804482,13,3,1,1605460392582,-5196970317972,2,9,-2230426445103,5,396589804482,15,4,1,772367904200,0,3,13,3332369953528,11,-3085230216576,7,528786405976,23,4]) ++ ([1,923357812371,0,1,7,292499225927,31,5,1,792539247457,0,2,23,654092824570,15,-100856716285,39,4,1,981591807087,0,1,7,7438030484183,47,5,1,849395205593,0,2,39,660983007470,15,7361003182790,55,5,1,1000385113764,0,2,39,273705919250,23,-385136506965,63,6,1,869566548850] ++ ([0,3,55,784911389484,47,-121028059542,31,-462163808358,95,6,1,771907758969,0,1,31,123788930928,127,7,1,848935060362,0,2,95,-539191109751,63,144420419416,167,5,1,132656746725,0,1,39,4244675301810,175,6,1,460145231,0,2,167,793179608964,47,5093610362172,183,6,1,151450053402] ++ [0,2,167,254912612573,55,5093610362172,191,7,1,20631488488,0,3,183,915729954398,175,-141199402799,63,5942545422534,255,8,1,0,0,2,191,165051907904,127,6791480482896])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,167,175,183,191,255],23,255,-9855546349225,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,927156905324,-5196970317972,3582811740424,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩] [⟨1,994181512375,-5196970317972,4577785515351,[(0, -67024607051)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩]) (HAppend.hAppend [⟨2,66232344499,0,2721887179599,[(0, 860924560825)],[2,3,7,11,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩] (HAppend.hAppend [⟨3,133256951550,0,2855936393701,[(2, -134049214102),(1, 1721849121650)],[3,7,11,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,1737656994076,-5196970317972,8572640676917,[(1, -1486950963402)],[5,7,13,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,904564505694,0,6073363211771,[(5, 2499277465146),(3, -2313922662432)],[7,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,861984910881,-5196970317972,5042120271694,[(1, 264393202988)],[9,11,13,15,31,47,63,95,127,175,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1060350056,0,2459346589219,[(9, 2582773682475),(3, 396589804482)],[11,15,31,47,63,95,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1605460392582,-5196970317972,8876946759323,[(9, -2230426445103),(5, 396589804482)],[13,15,31,47,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,772367904200,0,5544576805795,[(13, 3332369953528),(11, -3085230216576),(7, 528786405976)],[15,31,47,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,923357812371,0,5789255717509,[(7, 292499225927)],[23,31,55,63,95,127,183,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,792539247457,0,5645433522080,[(23, 654092824570),(15, -100856716285)],[31,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,981591807087,0,5061707415879,[(7, 7438030484183)],[39,47,55,63,127,167,175,183,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,849395205593,0,5117462867277,[(39, 660983007470),(15, 7361003182790)],[47,63,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,1000385113764,0,6174392224474,[(39, 273705919250),(23, -385136506965)],[55,63,127,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,869566548850,0,6107597330438,[(55, 784911389484),(47, -121028059542),(31, -462163808358)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨16,771907758969,0,6252289373145,[(31, 123788930928)],[95,127,255]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,848935060362,0,6791480482896,[(95, -539191109751),(63, 144420419416)],[127,255]⟩] (List.replicate 39 (default : Site))) (HAppend.hAppend [⟨18,132656746725,0,817032114069,[(39, 4244675301810)],[167,175,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,460145231,0,23852505105,[(167, 793179608964),(47, 5093610362172)],[175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,151450053402,0,1080781862302,[(167, 254912612573),(55, 5093610362172)],[183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,20631488488,0,165051907904,[(183, 915729954398),(175, -141199402799),(63, 5942545422534)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(191, 165051907904),(127, 6791480482896)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,167,175,183,191]⟩
def initial : Sparse.Cells := [(22, 90, 23606120834189),(21, 51, 31936917328772),(20, 9, -3370633113657),(19, 14, 36522243119162),(18, 3, 4180634741455),(17, 39, -281616182630631),(16, 11, -105858109708937),(15, 28, -173870742458081),(14, 6, -38877667865863),(13, 11, -26067644433077),(12, 3, -8553391163975),(11, 11, -107219787949145),(10, 3, -29989984938743),(9, 8, -78385227753832),(8, 2, -33295476949531),(7, 3, -23611617298977),(6, 1, -14855148071260),(5, 3, -30867482616524),(4, 1, -16606492237650),(3, 2, -17329392837128),(2, 1, -8994621788400),(1, 1, -15119541274248),(0, 1, -15052516667197)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,99,[]⟩]
def batchB001 : List Choice := [⟨3,50,[]⟩,⟨5,31,[]⟩]
def batchB003 : List Choice := [⟨7,18,[]⟩,⟨9,59,[50]⟩,⟨11,14,[]⟩]
def batchB006 : List Choice := [⟨13,13,[]⟩,⟨15,8,[]⟩,⟨23,14,[1,7]⟩,⟨31,7,[1]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,2,[]⟩,⟨127,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB006))⟩
end NOTTKernel.R06242

namespace NOTTKernel.R06242
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06242

namespace NOTTKernel.R06242
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06242

namespace NOTTKernel.R06242
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06242

namespace NOTTKernel.R06242
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(4503599627370496, 18, 537445425736832556725692364315764390380994289013382030221940387304770771303022484389430743281332333900405156682560253877240128337392342980012745669844185911923927327990467661848708286955828877299568615018371426855542213342189705765034444688905191167087150907714053187370275416630655938653071192262849920227676087802302829976111606954003070245938476768523626977074503753156486785125280315493178168250057079088440426524651689019423109224052158965416434398331706047908147728256099023155204743341485121807993403354364481374228420859924326835215277565400099380776458304931366656468162916516393347672629932205854211580614795286)] 8 14358282333115170179520514)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(4503599627370496, 6, 72318265073150897826444354449971478443730176718669880631866505940220337037561077375659840008403895544563142837521725910136713191099253144531635864143295638230237425121977546587804017537605662895871138426902)] 2 194623),(Sparse.frame 127 [(4503599627370496, 18, 537445425736832556725692364315764390380994289013382030221940387304770771303022484389430743281332333900405156682560253877240128337392342980012745669844185911923927327990467661848708286955828877299568615018371426855542213342189705765034444688905191167087150907714053187370275416630655938653071192262849920227676087802302829976111606954003070245938476768523626977074503753156486785125280315493178168250057079088440426524651689019423109224052158965416434398331706047908147728256099023155204743341485121807993403354364481374228420859924326835215277565400099380776458304931366656468162916516393347672629932205854211580614795286)] 1 95)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 99 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 3 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06242

namespace NOTTKernel.R06242
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R06242

namespace NOTTKernel.R06242
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06242

namespace NOTTKernel.R06242
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06242

namespace NOTTKernel.R06242
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06242

namespace NOTTKernel.R06242
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB006))
end NOTTKernel.R06242

namespace NOTTKernel.R06242
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,39],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06242
