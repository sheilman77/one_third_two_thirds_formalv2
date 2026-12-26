import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02252
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,5,5,87],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10034094282937,[],[[138667633965600000,4,4,5],[38573817900800000,7,5,6],[22894982052080000000,1,7],[1572145370239000000000,5,6,7],[898560080185000,13,3,5,6],[42617853670000000,1,0],[42617853670000000,1,1],[42617853670000000,1,2],[42617853670000000,1,3],[42617853670000000,1,4],[42617853670000000,1,5],[42617853670000000,1,6]]⟩
def wire : List Int := ((([8,2,-18539065140473,36,0,0,0,2319330702775,0,0,1,1,0,2315068917408,0,1,0,4261785367,2,1,1,2315068917408,0,1,0,4261785367,3,2,1,2411757169568,0,2,2,-193376504320,1,-193376504320,5,2,1,4942654783732,0,1,1,-5255171732648,7,3,1,5039343035892] ++ [0,2,5,-290064756480,3,-7882757598972,9,2,1,1412247051856,0,1,1,1805643731104,11,3,1,1508935304016,0,2,9,-290064756480,3,2708465596656,13,3,1,4039832918180,0,2,9,-7882757598972,5,2708465596656,15,4,1,4136521170340,0,3,13,-386753008640,11,-10510343465296,7,3611287462208,19,3]) ++ ([1,919869007019,0,1,3,4475664487647,23,4,1,3547454873343,0,2,19,-10510343465296,7,5967552650196,27,4,1,17047141467,0,2,19,3611287462208,11,5967552650196,31,5,1,2644633007791,0,3,27,-13137929331620,23,4514109327760,15,7459440812745,37,3,1,2306545346675,0,1,5,7908328311171,39,4] ++ [1,2403233598835,0,2,37,-386753008640,7,10544437748228,45,4,1,1403723481123,0,2,37,3611287462208,13,10544437748228,47,5,1,1500411733283,0,3,45,-483441260800,39,4514109327760,15,13180547185285,55,5,1,911345436286,0,2,39,7459440812745,23,13180547185285,63,6,1,8523570734,0,3,55,5416931193312])) ++ (([47,8951328975294,31,15816656622342,69,3,1,5651484047967,0,1,5,-2126487792705,71,4,1,5748172300127,0,2,69,-386753008640,7,-2835317056940,77,4,1,4748662182415,0,2,69,3611287462208,13,-2835317056940,79,5,1,4845350434575,0,3,77,-483441260800,71,4514109327760,15,-3544146321175,87,5,1,4256284137578] ++ [0,2,71,7459440812745,23,-3544146321175,95,6,1,3353462272026,0,3,87,5416931193312,79,8951328975294,31,-4252975585410,101,4,1,3015374610910,0,2,69,10544437748228,37,-2835317056940,103,5,1,3112062863070,0,3,101,-483441260800,71,13180547185285,39,-3544146321175,109,5,1,2112552745358,0,3,101,4514109327760]) ++ ([77,13180547185285,45,-3544146321175,111,6,1,2209240997518,0,4,109,-580129512960,103,5416931193312,79,15816656622342,47,-4252975585410,119,6,1,1620174700521,0,3,103,8951328975294,87,15816656622342,55,-4252975585410,127,7,1,717352834969,0,4,119,6319753058864,111,10443217137843,95,18452766059399,63,-4961804849645,215,6,1,3538931302609] ++ [0,1,87,4304117009814,223,7,1,2636109437057,0,2,215,6319753058864,95,5021469844783,247,7,1,902821865552,0,2,215,18452766059399,119,5021469844783,255,8,1,0,0,3,247,7222574924416,223,21088875496456,127,5738822679752])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,69,71,77,79,87,95,101,103,109,111,119,127,215,223,247,255],36,255,-18539065140473,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2319330702775,0,10943138531016,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,69,71,77,79,87,95,101,103,109,111,119,127,215,223,247,255]⟩] [⟨1,2315068917408,0,10938876745649,[(0, 4261785367)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,69,71,77,79,87,95,101,103,109,111,119,127,215,223,247,255]⟩]) (HAppend.hAppend [⟨2,2315068917408,0,11349320566364,[(0, 4261785367)],[2,3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩] [⟨3,2411757169568,0,11542697070684,[(2, -193376504320),(1, -193376504320)],[3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4942654783732,0,20764521317980,[(1, -5255171732648)],[5,7,13,15,23,31,37,39,45,47,55,63,69,71,77,79,87,95,101,103,109,111,119,127,215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5039343035892,0,24197827584392,[(5, -290064756480),(3, -7882757598972)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1412247051856,0,9133233014545,[(1, 1805643731104)],[9,11,13,15,27,31,45,47,63,77,79,95,109,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1508935304016,0,9423297771025,[(9, -290064756480),(3, 2708465596656)],[11,15,27,31,47,63,79,95,111,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,4039832918180,0,19789343292829,[(9, -7882757598972),(5, 2708465596656)],[13,15,31,45,47,63,77,79,95,109,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4136521170340,0,22908893990686,[(13, -386753008640),(11, -10510343465296),(7, 3611287462208)],[15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,919869007019,0,7067032583037,[(3, 4475664487647)],[19,23,27,31,55,63,87,95,119,127,215,223,247,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨11,3547454873343,0,19374496208704,[(19, -10510343465296),(7, 5967552650196)],[23,31,55,63,87,95,119,127,215,223,247,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,17047141467,0,3455745120829,[(19, 3611287462208),(11, 5967552650196)],[27,31,63,95,127,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,2644633007791,0,16593674452449,[(27, -13137929331620),(23, 4514109327760),(15, 7459440812745)],[31,63,95,127,223,255]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,2306545346675,0,12856193006809,[(5, 7908328311171)],[37,39,45,47,55,63,101,103,109,111,119,127,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨15,2403233598835,0,13653389836164,[(37, -386753008640),(7, 10544437748228)],[39,47,55,63,103,111,119,127,247,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,1403723481123,0,9244905544601,[(37, 3611287462208),(13, 10544437748228)],[45,47,63,109,111,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨17,1500411733283,0,9728346805401,[(45, -483441260800),(39, 4514109327760),(15, 13180547185285)],[47,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,911345436286,0,6193949023419,[(39, 7459440812745),(23, 13180547185285)],[55,63,119,127,247,255]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,8523570734,0,777017830107,[(55, 5416931193312),(47, 8951328975294),(31, 15816656622342)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨20,5651484047967,0,30660457380623,[(5, -2126487792705)],[69,71,77,79,87,95,101,103,109,111,119,127,215,223,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,5748172300127,0,34190451899195,[(69, -386753008640),(7, -2835317056940)],[71,79,87,95,103,111,119,127,215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨22,4748662182415,0,28782457489920,[(69, 3611287462208),(13, -2835317056940)],[77,79,95,109,111,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨23,4845350434575,0,31998696439937,[(77, -483441260800),(71, 4514109327760),(15, -3544146321175)],[79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,4256284137578,0,27875232360958,[(71, 7459440812745),(23, -3544146321175)],[87,95,119,127,215,223,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,3353462272026,0,24191588739151,[(87, 5416931193312),(79, 8951328975294),(31, -4252975585410)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨26,3015374610910,0,20116019632395,[(69, 10544437748228),(37, -2835317056940)],[101,103,109,111,119,127,247,255]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨27,3112062863070,0,21009904713910,[(101, -483441260800),(71, 13180547185285),(39, -3544146321175)],[103,111,119,127,247,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨28,2112552745358,0,15601910304635,[(101, 4514109327760),(77, 13180547185285),(45, -3544146321175)],[109,111,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨29,2209240997518,0,16182039817595,[(109, -580129512960),(103, 5416931193312),(79, 15816656622342),(47, -4252975585410)],[111,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨30,1620174700521,0,12058575738616,[(103, 8951328975294),(87, 15816656622342),(55, -4252975585410)],[119,127,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨31,717352834969,0,5738822679752,[(119, 6319753058864),(111, 10443217137843),(95, 18452766059399),(63, -4961804849645)],[127,255]⟩] (List.replicate 87 (default : Site))) (HAppend.hAppend [⟨32,3538931302609,0,25675340983815,[(87, 4304117009814)],[215,223,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨33,2636109437057,0,21088875496456,[(215, 6319753058864),(95, 5021469844783)],[223,255]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨34,902821865552,0,7222574924416,[(215, 18452766059399),(119, 5021469844783)],[247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨35,0,0,0,[(247, 7222574924416),(223, 21088875496456),(127, 5738822679752)],[255]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,69,71,77,79,87,95,101,103,109,111,119,127,215,223,247]⟩
def initial : Sparse.Cells := [(35, 248, 822600415217085),(34, 37, -124518354720891),(33, 51, -734236441089802),(32, 9, -170181971572110),(31, 160, -579624340255190),(30, 28, -261012433337296),(29, 48, -615608707011998),(28, 8, -106695714496098),(27, 10, -170558351153432),(26, 2, -34088988965754),(25, 42, -831833980528354),(24, 9, -208919024660436),(23, 15, -391052043515580),(22, 3, -73669236246203),(21, 4, -112111081820949),(20, 1, -25916462880459),(19, 42, -116017098451866),(18, 9, -75121476608756),(17, 15, -170286089230308),(16, 3, -36874910531991),(15, 4, -61937001301569),(14, 1, -15881646776583),(13, 18, -338331667184176),(12, 5, -52438450774576),(11, 5, -108924974484592),(10, 2, -28505030743558),(9, 8, -193524668407668),(8, 2, -45693426714072),(7, 3, -49058652906022),(6, 1, -16729159624002),(5, 3, -77301914761030),(4, 1, -23789975087754),(3, 2, -37456359718852),(2, 1, -18534803355106),(1, 1, -18534803355106),(0, 1, -18539065140473)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,28,[]⟩,⟨3,20,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,14,[]⟩,⟨11,8,[]⟩,⟨13,6,[]⟩,⟨15,4,[]⟩]
def batchB008 : List Choice := [⟨19,8,[]⟩,⟨23,4,[]⟩,⟨27,6,[]⟩,⟨31,2,[]⟩,⟨37,6,[]⟩,⟨39,4,[]⟩,⟨45,3,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨101,0,[]⟩,⟨103,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R02252

namespace NOTTKernel.R02252
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02252

namespace NOTTKernel.R02252
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02252

namespace NOTTKernel.R02252
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02252

namespace NOTTKernel.R02252
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02252

namespace NOTTKernel.R02252
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02252

namespace NOTTKernel.R02252
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R02252

namespace NOTTKernel.R02252
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,5,5,87],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02252
