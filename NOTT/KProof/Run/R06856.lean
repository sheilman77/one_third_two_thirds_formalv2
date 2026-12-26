import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06856
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,11,79],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10013526206935,[],[[11079794679100000,7,4,5],[135659509468800000,4,5,6],[1795260442084000000000,5,6,7],[3139270041086000,12,3,6],[130044747711550000000,25,7,20,173],[16907758670000000,1,0],[16907758670000000,1,1],[16907758670000000,1,2],[16907758670000000,1,3],[16907758670000000,1,4],[16907758670000000,1,5],[16907758670000000,1,6],[16907758670000000,1,7]]⟩
def wire : List Int := (([8,1,-14600306021038,26,0,0,0,2614421161165,0,0,1,1,1,2612730385298,0,1,0,1690775867,2,1,1,2612730385298,0,1,0,1690775867,3,2,1,2611039609431,0,2,2,3381551734,1,3381551734,5,2,1,2985188029074,0,1,1,-744915287552,7,3,1,2983497253207] ++ ([0,2,5,5072327601,3,-1117372931328,11,3,1,1364099357456,0,1,3,3740820755925,15,4,1,1736557001232,0,2,11,-1489830575104,7,4987761007900,21,3,1,1600129488548,0,1,5,4155175621578,23,4,1,1598438712681,0,2,21,6763103468,7,5540234162104,31,5,1,351498460706,0,2] ++ [23,6234701259875,15,6925292702630,37,3,1,2636121503536,0,1,5,1047199576614,39,4,1,2634430727669,0,2,37,6763103468,7,1396266102152,47,5,1,1387490475694,0,2,39,6234701259875,15,1745332627690,53,4,1,1251062963010,0,2,37,5540234162104,21,1396266102152,55,5,1,1249372187143,0,3])) ++ ([53,8453879335,39,6925292702630,23,1745332627690,63,6,1,2431935168,0,3,55,7481641511850,47,8310351243156,31,2094399153228,75,4,1,2168992710302,0,1,11,-3219573411384,79,5,1,2541450354078,0,2,75,-1862288218880,15,-4024466764230,95,6,1,1156391813552,0,2,79,8310351243156,31,-4829360117076,111,6] ++ ([1,2192383828540,0,2,79,2094399153228,47,-4829360117076,127,7,1,807325288014,0,3,111,9695409783682,95,2443465678766,63,-5634253469922,207,6,1,1734125066064,0,1,79,4843951728084,223,7,1,349066525538,0,2,207,9695409783682,95,5651277016098,239,7,1,1385058540526,0,2,207,2443465678766,111,5651277016098] ++ [255,8,1,0,0,3,239,11080468324208,223,2792532204304,127,6458602304112])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,207,223,239,255],26,255,-14600306021038,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2614421161165,0,12100103198470,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend [⟨1,2612730385298,0,12098412422603,[(0, 1690775867)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,207,223,239,255]⟩] [⟨2,2612730385298,0,12098412422603,[(0, 1690775867)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend [⟨3,2611039609431,0,12095030870869,[(2, 3381551734),(1, 3381551734)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2985188029074,0,13315387972339,[(1, -744915287552)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2983497253207,0,14693683409397,[(5, 5072327601),(3, -1117372931328)],[7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,1364099357456,0,8354210114944,[(3, 3740820755925)],[11,15,31,47,63,75,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,1736557001232,0,9844040690048,[(11, -1489830575104),(7, 4987761007900)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,1600129488548,0,9160212350761,[(5, 4155175621578)],[21,23,31,53,55,63,95,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,1598438712681,0,9153449247293,[(21, 6763103468),(7, 5540234162104)],[23,31,55,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,351498460706,0,2918747987418,[(23, 6234701259875),(15, 6925292702630)],[31,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨11,2636121503536,0,13854678387479,[(5, 1047199576614)],[37,39,47,53,55,63,111,127,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨12,2634430727669,0,15231283048670,[(37, 6763103468),(7, 1396266102152)],[39,47,55,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,1387490475694,0,9134700077346,[(39, 6234701259875),(15, 1745332627690)],[47,63,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,1251062963010,0,8314444225375,[(37, 5540234162104),(21, 1396266102152)],[53,55,63,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,1249372187143,0,8305990346040,[(53, 8453879335),(39, 6925292702630),(23, 1745332627690)],[55,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,2431935168,0,824348834190,[(55, 7481641511850),(47, 8310351243156),(31, 2094399153228)],[63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨17,2168992710302,0,14891872244678,[(11, -3219573411384)],[75,79,95,111,127,207,223,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨18,2541450354078,0,16754160463558,[(75, -1862288218880),(15, -4024466764230)],[79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,1156391813552,0,8443809220402,[(79, 8310351243156),(31, -4829360117076)],[95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,2192383828540,0,16154012087794,[(79, 2094399153228),(47, -4829360117076)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,807325288014,0,6458602304112,[(111, 9695409783682),(95, 2443465678766),(63, -5634253469922)],[127,255]⟩] (HAppend.hAppend (List.replicate 79 (default : Site)) [⟨22,1734125066064,0,12487941987986,[(79, 4843951728084)],[207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,349066525538,0,2792532204304,[(207, 9695409783682),(95, 5651277016098)],[223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨24,1385058540526,0,11080468324208,[(207, 2443465678766),(111, 5651277016098)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,0,0,0,[(239, 11080468324208),(223, 2792532204304),(127, 6458602304112)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,207,223,239]⟩
def initial : Sparse.Cells := [(25, 106, 130206710956808),(24, 23, -184026457980413),(23, 23, -48311504016985),(22, 7, -74576096316298),(21, 60, -344050477448290),(20, 16, -216975053673045),(19, 16, -132023708444029),(18, 7, -108483758412886),(17, 2, -28147972697792),(16, 28, -31514625572568),(15, 10, -82037778299902),(14, 2, -18548185602998),(13, 9, -79687848279071),(12, 4, -56864441000837),(11, 1, -14296330956109),(10, 9, -38248167679551),(9, 4, -41324560776017),(8, 1, -11188354911145),(7, 5, -56488875456184),(6, 2, -21708825875024),(5, 3, -46763671454652),(4, 1, -15343530532723),(3, 2, -29190467386874),(2, 1, -14598615245171),(1, 1, -14598615245171),(0, 1, -14600306021038)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,3,[]⟩,⟨2,3,[]⟩,⟨3,2,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,5,[]⟩,⟨15,4,[]⟩,⟨21,5,[]⟩,⟨23,4,[]⟩,⟨31,4,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,1,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06856

namespace NOTTKernel.R06856
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06856

namespace NOTTKernel.R06856
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06856

namespace NOTTKernel.R06856
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06856

namespace NOTTKernel.R06856
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06856

namespace NOTTKernel.R06856
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06856

namespace NOTTKernel.R06856
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,11,79],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06856
