import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08582
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,7,71],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10043102023392,[],[[263719392075400000,4,5,6],[31207642118400000000,1,7],[1787706664496000000000,5,6,7],[2459722955834000,28,4,6,5],[53877529240000000,1,0],[53877529240000000,1,1],[53877529240000000,1,2],[53877529240000000,1,3],[53877529240000000,1,4],[53877529240000000,1,5],[53877529240000000,1,6]]⟩
def wire : List Int := (([8,7,-25030358861262,26,0,0,0,3158478482306,0,0,1,1,0,3153090729382,0,1,0,5387752924,2,1,0,3153090729382,0,1,0,5387752924,3,2,1,3147702976458,0,2,2,10775505848,1,10775505848,5,2,1,3147702976458,0,1,1,10775505848,7,3,1,5122009605461] ++ ([0,2,5,-5922919887009,3,-5922919887009,11,3,1,3334302940965,0,1,3,-559799893521,15,4,1,5308609569968,0,2,11,-7897226516012,7,-746399858028,21,3,1,682592267700,0,1,5,7395332126274,23,4,1,2656898896703,0,2,21,-7897226516012,7,9860442835032,31,5,1,2843498861210,0,2] ++ [23,-932999822535,15,12325553543790,43,4,1,499733549857,0,1,11,11338277564432,47,5,1,2474040178860,0,2,43,-9871533145015,15,14172846955540,63,6,1,8929470102,0,2,47,14790664252548,31,17007416346648,71,4,1,6446137682703,0,1,7,-5296512308968,79,5,1,6632737647210,0,2,71,-932999822535])) ++ ([15,-6620640386210,87,5,1,3981026973945,0,2,71,12325553543790,23,-6620640386210,95,6,1,4167626938452,0,3,87,-1119599787042,79,14790664252548,31,-7944768463452,111,6,1,3798168256102,0,2,79,17007416346648,47,-7944768463452,127,7,1,1333057547344,0,3,111,17255774961306,95,19841985737756,63,-9268896540694,199,5] ++ ([1,5113080135359,0,1,71,6665287736720,207,6,1,5299680099866,0,2,199,-1119599787042,79,7998345284064,215,6,1,2647969426601,0,2,199,14790664252548,87,7998345284064,223,7,1,2834569391108,0,3,215,-1306199751549,207,17255774961306,95,9331402831408,239,7,1,2465110708758,0,2,207,19841985737756,111,9331402831408] ++ [255,8,1,0,0,3,239,19720885670064,223,22676555128864,127,10664460378752])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,71,79,87,95,111,127,199,207,215,223,239,255],26,255,-25030358861262,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3158478482306,0,16984249231205,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩] (HAppend.hAppend [⟨1,3153090729382,0,16978861478281,[(0, 5387752924)],[1,3,5,7,11,15,21,23,31,43,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩] [⟨2,3153090729382,0,17103948122350,[(0, 5387752924)],[2,3,7,11,15,23,31,43,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩])) (HAppend.hAppend [⟨3,3147702976458,0,17093172616502,[(2, 10775505848),(1, 10775505848)],[3,7,11,15,23,31,43,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3147702976458,0,16968085972433,[(1, 10775505848)],[5,7,15,21,23,31,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5122009605461,0,27330423197203,[(5, -5922919887009),(3, -5922919887009)],[7,15,23,31,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,3334302940965,0,17652972510023,[(3, -559799893521)],[11,15,31,43,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,5308609569968,0,30359075046146,[(11, -7897226516012),(7, -746399858028)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,682592267700,0,9572753846159,[(5, 7395332126274)],[21,23,31,63,87,95,127,215,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,2656898896703,0,17469980362171,[(21, -7897226516012),(7, 9860442835032)],[23,31,63,87,95,127,215,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2843498861210,0,18402980184706,[(23, -932999822535),(15, 12325553543790)],[31,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨11,499733549857,0,6314694945591,[(11, 11338277564432)],[43,47,63,111,127,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,2474040178860,0,16186228090606,[(43, -9871533145015),(15, 14172846955540)],[47,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,8929470102,0,1395563838058,[(47, 14790664252548),(31, 17007416346648)],[63,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,6446137682703,0,41694254205169,[(7, -5296512308968)],[71,79,87,95,111,127,199,207,215,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,6632737647210,0,44927651686706,[(71, -932999822535),(15, -6620640386210)],[79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,3981026973945,0,29368700661379,[(71, 12325553543790),(23, -6620640386210)],[87,95,127,215,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,4167626938452,0,30506446116508,[(87, -1119599787042),(79, 14790664252548),(31, -7944768463452)],[95,127,223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨18,3798168256102,0,27920235340058,[(79, 17007416346648),(47, -7944768463452)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,1333057547344,0,10664460378752,[(111, 17255774961306),(95, 19841985737756),(63, -9268896540694)],[127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 71 (default : Site)) (HAppend.hAppend [⟨20,5113080135359,0,36161019629863,[(71, 6665287736720)],[199,207,215,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,5299680099866,0,39562871407820,[(199, -1119599787042),(79, 7998345284064)],[207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,2647969426601,0,21370355377315,[(199, 14790664252548),(87, 7998345284064)],[215,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,2834569391108,0,22676555128864,[(215, -1306199751549),(207, 17255774961306),(95, 9331402831408)],[223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨24,2465110708758,0,19720885670064,[(207, 19841985737756),(111, 9331402831408)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,0,0,0,[(239, 19720885670064),(223, 22676555128864),(127, 10664460378752)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,71,79,87,95,111,127,199,207,215,223,239]⟩
def initial : Sparse.Cells := [(25, 126, 519383433700250),(24, 26, -341933627321880),(23, 45, -756672537204126),(22, 10, -175297502703649),(21, 11, -334673132134538),(20, 3, -88705020185241),(19, 55, -501743730825648),(18, 15, -365493380773778),(17, 24, -647407097378607),(16, 7, -186952892264500),(15, 8, -306596074860683),(14, 3, -108700883395401),(13, 16, -75585190147893),(12, 7, -139343257442115),(11, 2, -28471435863158),(10, 9, -192843329593446),(9, 4, -88746107955629),(8, 1, -17618863476216),(7, 5, -161992990066627),(6, 2, -51147990992022),(5, 3, -92811346468497),(4, 1, -25014195602490),(3, 2, -50028391204980),(2, 1, -25024971108338),(1, 1, -25024971108338),(0, 1, -25030358861262)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,14,[]⟩,⟨5,10,[]⟩,⟨7,6,[]⟩,⟨11,8,[]⟩,⟨15,4,[]⟩,⟨21,4,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨43,8,[]⟩,⟨47,2,[]⟩,⟨63,1,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨199,0,[]⟩,⟨207,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08582

namespace NOTTKernel.R08582
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08582

namespace NOTTKernel.R08582
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08582

namespace NOTTKernel.R08582
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08582

namespace NOTTKernel.R08582
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08582

namespace NOTTKernel.R08582
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08582

namespace NOTTKernel.R08582
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,7,71],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08582
