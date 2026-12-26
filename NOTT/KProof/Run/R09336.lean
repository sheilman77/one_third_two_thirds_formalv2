import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09336
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,15,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨933660000000000,9342433653898625280,[1,1,1,2,1,3,2,5,1,4,9,5,14,5,14,10,38,14,52],[[247702820003284464000000,15],[4833678167242797600000,7,0,1],[7110737915885931600000,7,5,6],[4840970234616079200000000,1,7],[227705974864313400000000000,5,6,7],[7292067373281600000000,1,0],[7292067373281600000000,1,1],[7292067373281600000000,1,2],[7292067373281600000000,1,3],[7292067373281600000000,1,4],[7292067373281600000000,1,5],[7292067373281600000000,1,6],[1,33,5,0,7431084600098533920000000000],[1,34,5,1,7431084600098533920000000000],[1,33,7,0,7431084600098533920000000000],[1,34,7,1,2477028200032844640000000000],[1,33,15,0,7431084600098533920000000000],[1,34,15,1,1486216920019706784000000000],[1,33,21,0,7431084600098533920000000000],[1,34,21,1,7431084600098533920000000000],[1,33,23,0,14862169200197067840000000000],[1,34,23,1,3715542300049266960000000000],[1,33,31,0,22293253800295601760000000000],[1,34,31,1,2477028200032844640000000000],[1,33,47,0,7431084600098533920000000000],[1,34,47,1,1486216920019706784000000000],[1,33,63,0,29724338400394135680000000000],[1,34,63,1,2123167028599581120000000000],[1,33,79,0,7431084600098533920000000000],[1,34,79,1,1486216920019706784000000000],[1,33,95,0,29724338400394135680000000000],[1,34,95,1,2123167028599581120000000000],[1,33,111,0,14862169200197067840000000000],[1,34,111,1,1486216920019706784000000000],[1,33,127,0,74310846000985339200000000000],[1,34,127,1,1955548578973298400000000000],[1,33,223,0,29724338400394135680000000000],[1,34,223,1,2123167028599581120000000000],[1,33,255,0,104035184401379474880000000000],[1,34,255,1,2000676623103451440000000000]]⟩
def wire : List Int := (([8,7,-1809010802568,19,0,0,0,652638585211,0,0,1,1,0,5467137031,0,1,0,647171448180,2,1,0,1169570455471,0,1,0,-516931870260,3,2,1,522399007291,0,2,2,1294342896360,1,-1033863740520,5,2,1,4686117455,-7959090675512,1,1,1562039152,7,3,1,521617987715] ++ [-2653030225171,2,5,-1550795610780,3,2343058728,11,3,1,521617987715,0,1,3,2343058728,15,4,1,954017532546,-1591818135103,2,11,-1729598179324,7,-1729598179324,21,3,1,3905097879,-7959090675512,1,5,2343058728,23,4,1,520836968139,-3979545337756,2,21,-2067727481040,7,3124078304,31,5,1,953236512970,-2653030225171,2]) ++ ([23,-2161997724155,15,3905097880,47,5,1,2343058728,-1591818135103,1,15,4758372369090,63,6,1,1562039152,-2274025907290,2,47,4686117456,31,5710046842908,79,5,1,1227064075316,-1591818135103,1,15,-1365232713850,95,6,1,1226283055740,-2274025907290,2,79,4686117456,31,-1638279256620,111,6,1,275389601498,-1591818135103,2,79,5710046842908] ++ [47,-1638279256620,127,7,1,274608581922,-2094497546188,3,111,5467137032,95,6661721316726,63,-1911325799390,223,7,1,951674473818,-2274025907290,1,95,1922260073454,255,8,1,0,-2142832104946,2,223,7613395790544,127,2196868655376]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,223,255],19,255,-1809010802568,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,652638585211,0,2416941039759,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,223,255]⟩] [⟨1,5467137031,0,1769769591579,[(0, 647171448180)],[1,3,5,7,11,15,21,23,31,47,63,79,95,111,127,223,255]⟩]) (HAppend.hAppend [⟨2,1169570455471,0,4615689118296,[(0, -516931870260)],[2,3,7,11,15,23,31,47,63,79,95,111,127,223,255]⟩] [⟨3,522399007291,0,3321346221936,[(2, 1294342896360),(1, -1033863740520)],[3,7,11,15,23,31,47,63,79,95,111,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4686117455,-7959090675512,1768207552427,[(1, 1562039152)],[5,7,15,21,23,31,47,63,79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,521617987715,-2653030225171,3319003163208,[(5, -1550795610780),(3, 2343058728)],[7,15,23,31,47,63,79,95,111,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,521617987715,0,3319003163208,[(3, 2343058728)],[11,15,31,47,63,79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,954017532546,-1591818135103,5048601342532,[(11, -1729598179324),(7, -1729598179324)],[15,31,47,63,79,95,111,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,3905097879,-7959090675512,1765864493699,[(5, 2343058728)],[21,23,31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,520836968139,-3979545337756,3833591974739,[(21, -2067727481040),(7, 3124078304)],[23,31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,953236512970,-2653030225171,5995589698894,[(23, -2161997724155),(15, 3905097880)],[31,63,95,127,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,2343058728,-1591818135103,290228973442,[(15, 4758372369090)],[47,63,111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,1562039152,-2274025907290,285542855986,[(47, 4686117456),(31, 5710046842908)],[63,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,1227064075316,-1591818135103,7912382635316,[(15, -1365232713850)],[79,95,111,127,223,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,1226283055740,-2274025907290,8858589972102,[(79, 4686117456),(31, -1638279256620)],[95,127,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,275389601498,-1591818135103,2202335792408,[(79, 5710046842908),(47, -1638279256620)],[111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,274608581922,-2094497546188,2196868655376,[(111, 5467137032),(95, 6661721316726),(63, -1911325799390)],[127,255]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨17,951674473818,-2274025907290,7613395790544,[(95, 1922260073454)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,0,-2142832104946,0,[(223, 7613395790544),(127, 2196868655376)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,79,95,111,127,223]⟩
def initial : Sparse.Cells := [(18, 52, 45779175386350),(17, 14, -79859007215998),(16, 38, -64430367369568),(15, 10, -14202239804342),(14, 14, -106770648244354),(13, 5, -32589551575241),(12, 14, -10017687933902),(11, 5, -1971526160541),(10, 9, -59460013946807),(9, 4, -25068160533596),(8, 1, -9117024932020),(7, 5, -25763388005991),(6, 2, -3222616753920),(5, 3, -13892780355449),(4, 1, -9119367990748),(3, 2, -3227302871376),(2, 1, -2325942672828),(1, 1, -1161839354388),(0, 1, -1809010802568)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,3,[]⟩,⟨5,77,[]⟩,⟨7,6,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩]
def batchB005 : List Choice := [⟨21,20,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨47,4,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R09336

namespace NOTTKernel.R09336
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09336

namespace NOTTKernel.R09336
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09336

namespace NOTTKernel.R09336
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09336

namespace NOTTKernel.R09336
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09336

namespace NOTTKernel.R09336
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09336

namespace NOTTKernel.R09336
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R09336

namespace NOTTKernel.R09336
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,15,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09336
