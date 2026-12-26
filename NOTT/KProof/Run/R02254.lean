import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02254
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,5,5,101],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10030265571191,[],[[138641335556700000,4,4,5],[39140206831690000,7,5,6],[21757418300600000000,1,7],[1742062049508000000000,5,6,7],[785545278094000,13,3,5,6],[37831963990000000,1,0],[37831963990000000,1,1],[37831963990000000,1,2],[37831963990000000,1,3],[37831963990000000,1,4],[37831963990000000,1,5],[37831963990000000,1,6]]⟩
def wire : List Int := ((([8,2,-17591801837218,38,0,0,0,2202224204850,0,0,1,1,0,2198441008451,0,1,0,3783196399,2,1,1,2198441008451,0,1,0,3783196399,3,2,1,2295588704338,0,2,2,-194295391774,1,-194295391774,5,2,1,5010480594648,0,1,1,-5624079172394,7,3,1,5107628290535] ++ [0,2,5,-291443087661,3,-8436118758591,9,2,1,1409112533958,0,1,1,1578656948986,11,3,1,1506260229845,0,2,9,-291443087661,3,2367985423479,13,3,1,4221152120155,0,2,9,-8436118758591,5,2367985423479,15,4,1,4318299816042,0,3,13,-388590783548,11,-11248158344788,7,3157313897972,19,3]) ++ ([1,804461260087,0,1,3,4473382332753,23,4,1,3616500846284,0,2,19,-11248158344788,7,5964509777004,27,4,1,15132785594,0,2,19,3157313897972,11,5964509777004,31,5,1,2827172371791,0,3,27,-14060197930985,23,3946642372465,15,7455637221255,37,3,1,2190874615655,0,1,5,8458817936979,39,4] ++ [1,2288022311542,0,2,37,-388590783548,7,11278423915972,45,4,1,1401546141162,0,2,37,3157313897972,13,11278423915972,47,5,1,1498693837049,0,3,45,-485738479435,39,3946642372465,15,14098029894965,55,5,1,796894867291,0,2,39,7455637221255,23,14098029894965,63,6,1,7566392798,0,3,55,4735970846958])) ++ (([47,8946764665506,31,16917635873958,69,3,1,5436593982402,0,1,5,-1278340163262,71,4,1,5533741678289,0,2,69,-388590783548,7,-1704453551016,77,4,1,4647265507909,0,2,69,3157313897972,13,-1704453551016,79,5,1,4744413203796,0,3,77,-485738479435,71,3946642372465,15,-2130566938770,87,5,1,4042614234038] ++ [0,2,71,7455637221255,23,-2130566938770,95,6,1,3253285759545,0,3,87,4735970846958,79,8946764665506,31,-2556680326524,101,4,1,2616988003409,0,2,69,11278423915972,37,-1704453551016,103,5,1,2714135699296,0,3,101,-485738479435,71,14098029894965,39,-2130566938770,109,5,1,1827659528916,0,3,101,3946642372465]) ++ ([77,14098029894965,45,-2130566938770,111,6,1,1924807224803,0,4,109,-582886175322,103,4735970846958,79,16917635873958,47,-2556680326524,119,6,1,1223008255045,0,3,103,8946764665506,87,16917635873958,55,-2556680326524,127,7,1,433679780552,0,4,119,5525299321451,111,10437892109757,95,19737241852951,63,-2982793714278,229,5,1,2183308222857] ++ ([0,1,101,2168398902760,231,6,1,2280455918744,0,2,229,-582886175322,103,2602078683312,237,6,1,1393979748364,0,2,229,4735970846958,109,2602078683312,239,7,1,1491127444251,0,3,237,-680033871209,231,5525299321451,111,3035758463864,247,7,1,789328474493,0,2,231,10437892109757,119,3035758463864,255,8] ++ [1,0,0,3,247,6314627795944,239,11929019554008,127,3469438244416]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,69,71,77,79,87,95,101,103,109,111,119,127,229,231,237,239,247,255],38,255,-17591801837218,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2202224204850,0,10599589307839,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,69,71,77,79,87,95,101,103,109,111,119,127,229,231,237,239,247,255]⟩] [⟨1,2198441008451,0,10595806111440,[(0, 3783196399)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,69,71,77,79,87,95,101,103,109,111,119,127,229,231,237,239,247,255]⟩]) (HAppend.hAppend [⟨2,2198441008451,0,10780483312062,[(0, 3783196399)],[2,3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩] [⟨3,2295588704338,0,10974778703836,[(2, -194295391774),(1, -194295391774)],[3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5010480594648,0,20563802551160,[(1, -5624079172394)],[5,7,13,15,23,31,37,39,45,47,55,63,69,71,77,79,87,95,101,103,109,111,119,127,229,231,237,239,247,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5107628290535,0,23956676514323,[(5, -291443087661),(3, -8436118758591)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,1409112533958,0,9017149162454,[(1, 1578656948986)],[9,11,13,15,27,31,45,47,63,77,79,95,109,111,127,237,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,1506260229845,0,9308592250115,[(9, -291443087661),(3, 2367985423479)],[11,15,27,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,4221152120155,0,20226094632181,[(9, -8436118758591),(5, 2367985423479)],[13,15,31,45,47,63,77,79,95,109,111,127,237,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,4318299816042,0,23531439090609,[(13, -388590783548),(11, -11248158344788),(7, 3157313897972)],[15,31,47,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,804461260087,0,6501396371083,[(3, 4473382332753)],[19,23,27,31,55,63,87,95,119,127,247,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,3616500846284,0,19320645272061,[(19, -11248158344788),(7, 5964509777004)],[23,31,55,63,87,95,119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,15132785594,0,3344082473111,[(19, 3157313897972),(11, 5964509777004)],[27,31,63,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,2827172371791,0,17404280404096,[(27, -14060197930985),(23, 3946642372465),(15, 7455637221255)],[31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,2190874615655,0,12104984614181,[(5, 8458817936979)],[37,39,45,47,55,63,101,103,109,111,119,127,229,231,237,239,247,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,2288022311542,0,12678252598351,[(37, -388590783548),(7, 11278423915972)],[39,47,55,63,103,111,119,127,231,239,247,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨16,1401546141162,0,8947670716209,[(37, 3157313897972),(13, 11278423915972)],[45,47,63,109,111,127,237,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,1498693837049,0,9433409195644,[(45, -485738479435),(39, 3946642372465),(15, 14098029894965)],[47,63,111,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,796894867291,0,5222615377096,[(39, 7455637221255),(23, 14098029894965)],[55,63,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,7566392798,0,486644530138,[(55, 4735970846958),(47, 8946764665506),(31, 16917635873958)],[63,127,255]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨20,5436593982402,0,28549510467288,[(5, -1278340163262)],[69,71,77,79,87,95,101,103,109,111,119,127,229,231,237,239,247,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,5533741678289,0,32039532126338,[(69, -388590783548),(7, -1704453551016)],[71,79,87,95,103,111,119,127,231,239,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨22,4647265507909,0,27422474073816,[(69, 3157313897972),(13, -1704453551016)],[77,79,95,109,111,127,237,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨23,4744413203796,0,30824966228131,[(77, -485738479435),(71, 3946642372465),(15, -2130566938770)],[79,95,111,127,239,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,4042614234038,0,25912373439825,[(71, 7455637221255),(23, -2130566938770)],[87,95,119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,3253285759545,0,23206680097367,[(87, 4735970846958),(79, 8946764665506),(31, -2556680326524)],[95,127,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨26,2616988003409,0,17271086551316,[(69, 11278423915972),(37, -1704453551016)],[101,103,109,111,119,127,229,231,237,239,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨27,2714135699296,0,17941502231373,[(101, -485738479435),(71, 14098029894965),(39, -2130566938770)],[103,111,119,127,231,239,247,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨28,1827659528916,0,13324444178851,[(101, 3946642372465),(77, 14098029894965),(45, -2130566938770)],[109,111,127,237,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨29,1924807224803,0,13907330354173,[(109, -582886175322),(103, 4735970846958),(79, 16917635873958),(47, -2556680326524)],[111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨30,1223008255045,0,8994737565867,[(103, 8946764665506),(87, 16917635873958),(55, -2556680326524)],[119,127,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨31,433679780552,0,3469438244416,[(119, 5525299321451),(111, 10437892109757),(95, 19737241852951),(63, -2982793714278)],[127,255]⟩]) (HAppend.hAppend (List.replicate 101 (default : Site)) (HAppend.hAppend [⟨32,2183308222857,0,15984956529757,[(101, 2168398902760)],[229,231,237,239,247,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨33,2280455918744,0,16752519905701,[(229, -582886175322),(103, 2602078683312)],[231,239,247,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨34,1393979748364,0,11248985682799,[(229, 4735970846958),(109, 2602078683312)],[237,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨35,1491127444251,0,11929019554008,[(237, -680033871209),(231, 5525299321451),(111, 3035758463864)],[239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨36,789328474493,0,6314627795944,[(231, 10437892109757),(119, 3035758463864)],[247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨37,0,0,0,[(247, 6314627795944),(239, 11929019554008),(127, 3469438244416)],[255]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,69,71,77,79,87,95,101,103,109,111,119,127,229,231,237,239,247]⟩
def initial : Sparse.Cells := [(37, 270, 795004815068030),(36, 40, -121427597362421),(35, 70, -534522944624864),(34, 10, -85278787403228),(33, 12, -146429109113021),(32, 2, -25332949682233),(31, 160, -191771242669565),(30, 28, -185254430554676),(29, 48, -508034707519409),(28, 8, -90234408881407),(27, 10, -145951173913264),(26, 2, -29669747487753),(25, 42, -776240036586284),(24, 9, -193924138946629),(23, 15, -372088777604277),(22, 3, -70031624020693),(21, 4, -105932795896313),(20, 1, -24490437976475),(19, 42, -81656092102426),(18, 9, -64095364276749),(17, 15, -157871299398975),(16, 3, -34328710986476),(15, 4, -57247005395108),(14, 1, -14753279876234),(13, 18, -341032081763158),(12, 5, -49539168270446),(11, 5, -107161057241486),(10, 2, -26617863399680),(9, 8, -193409176228666),(8, 2, -45289592840158),(7, 3, -47129461997722),(6, 1, -16009361691833),(5, 3, -75940406483242),(4, 1, -23212097813213),(3, 2, -35564628065186),(2, 1, -17588018640819),(1, 1, -17588018640819),(0, 1, -17591801837218)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,22,[]⟩,⟨3,12,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,14,[]⟩,⟨11,8,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,8,[]⟩,⟨23,4,[]⟩,⟨27,3,[]⟩,⟨31,2,[]⟩,⟨37,6,[]⟩]
def batchB013 : List Choice := [⟨39,4,[]⟩,⟨45,3,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨101,0,[]⟩,⟨103,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨229,0,[]⟩,⟨231,0,[]⟩,⟨237,0,[]⟩,⟨239,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB013)⟩
end NOTTKernel.R02254

namespace NOTTKernel.R02254
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02254

namespace NOTTKernel.R02254
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02254

namespace NOTTKernel.R02254
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02254

namespace NOTTKernel.R02254
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02254

namespace NOTTKernel.R02254
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02254

namespace NOTTKernel.R02254
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB013)
end NOTTKernel.R02254

namespace NOTTKernel.R02254
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,5,5,101],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02254
