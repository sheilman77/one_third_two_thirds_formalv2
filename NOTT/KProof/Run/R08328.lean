import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08328
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,21,87],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10016428245617,[],[[382912835691200000,4,3,4],[131159211020500000,4,5,6],[1030151175972000000000,5,4,6],[38311818876140000000,1,7],[20535307020000000,1,0],[20535307020000000,1,1],[20535307020000000,1,2],[20535307020000000,1,3],[20535307020000000,1,4],[20535307020000000,1,5],[20535307020000000,1,6]]⟩
def wire : List Int := (([8,7,-33937684760361,27,0,0,0,3845556602524,0,0,1,1,0,3843503071822,0,1,0,2053530702,2,1,0,3843503071822,0,1,0,2053530702,3,2,1,4120210085504,0,2,2,-553414027364,1,-553414027364,5,2,1,5245845167099,0,1,1,-2804684190554,7,3,1,5522552180781] ++ ([0,2,5,-830121041046,3,-4207026285831,11,3,1,10267653507,0,1,3,12329827295991,15,4,1,1412609748784,0,2,11,-5609368381108,7,16439769727988,21,3,1,6829341002605,0,1,5,-4750487506518,23,4,1,7106048016287,0,2,21,-1106828054728,7,-6333983342024,31,5,1,2996105584290,0,2] ++ [23,20549712159985,15,-7917479177530,37,3,1,3836715620570,0,1,5,4227388639587,39,4,1,4113422634252,0,2,37,-1106828054728,7,5636518186116,47,5,1,3480202255,0,2,39,20549712159985,15,7045647732645,53,4,1,5420211456076,0,2,37,-6333983342024,21,5636518186116,55,5,1,5696918469758,0,3])) ++ ([53,-1383535068410,39,-7917479177530,23,7045647732645,63,6,1,1586976037761,0,3,55,24659654591982,47,-9500975013036,31,8454777279174,85,4,1,9073546852458,0,1,21,-8976823399412,87,5,1,9350253866140,0,2,85,-1383535068410,23,-11221029249265,95,6,1,5240311434143,0,2,87,24659654591982,31,-13465235099118,117,5] ++ ([1,7664417305929,0,2,85,7045647732645,53,-11221029249265,119,6,1,7941124319611,0,3,117,-1660242082092,87,8454777279174,55,-13465235099118,127,7,1,3831181887614,0,3,119,28769597023979,95,9863906825703,63,-15709440948971,215,6,1,5519071978526,0,1,87,22987091325684,223,7,1,1409129546529,0,2,215,28769597023979] ++ [95,26818273213298,247,7,1,4109942431997,0,2,215,9863906825703,119,26818273213298,255,8,1,0,0,3,247,32879539455976,223,11273036372232,127,30649455100912])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,215,223,247,255],27,255,-33937684760361,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3845556602524,0,18653785289771,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,215,223,247,255]⟩] (HAppend.hAppend [⟨1,3843503071822,0,18651731759069,[(0, 2053530702)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,215,223,247,255]⟩] [⟨2,3843503071822,0,18651731759069,[(0, 2053530702)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,215,223,247,255]⟩])) (HAppend.hAppend [⟨3,4120210085504,0,19205145786433,[(2, -553414027364),(1, -553414027364)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,215,223,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5245845167099,0,28094335558492,[(1, -2804684190554)],[5,7,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,215,223,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5522552180781,0,28924456599538,[(5, -830121041046),(3, -4207026285831)],[7,15,23,31,39,47,55,63,87,95,119,127,215,223,247,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,10267653507,0,6875318490442,[(3, 12329827295991)],[11,15,31,47,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,1412609748784,0,12484686871550,[(11, -5609368381108),(7, 16439769727988)],[15,31,47,63,95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,6829341002605,0,42837675536372,[(5, -4750487506518)],[21,23,31,53,55,63,85,87,95,117,119,127,215,223,247,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,7106048016287,0,43944503591100,[(21, -1106828054728),(7, -6333983342024)],[23,31,55,63,87,95,119,127,215,223,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2996105584290,0,23394791431115,[(23, 20549712159985),(15, -7917479177530)],[31,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨11,3836715620570,0,24881923244162,[(5, 4227388639587)],[37,39,47,53,55,63,117,119,127,247,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,4113422634252,0,25988751298890,[(37, -1106828054728),(7, 5636518186116)],[39,47,55,63,119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,3480202255,0,5439039138905,[(39, 20549712159985),(15, 7045647732645)],[47,63,127,255]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,5420211456076,0,38216133675513,[(37, -6333983342024),(21, 5636518186116)],[53,55,63,117,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,5696918469758,0,39599668743923,[(53, -1383535068410),(39, -7917479177530),(23, 7045647732645)],[55,63,119,127,247,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,1586976037761,0,14940014151941,[(55, 24659654591982),(47, -9500975013036),(31, 8454777279174)],[63,127,255]⟩] (List.replicate 21 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,9073546852458,0,61367429109102,[(21, -8976823399412)],[85,87,95,117,119,127,215,223,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,9350253866140,0,62750964177512,[(85, -1383535068410),(23, -11221029249265)],[87,95,119,127,215,223,247,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,5240311434143,0,38091309585530,[(87, 24659654591982),(31, -13465235099118)],[95,127,223,255]⟩] (List.replicate 21 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,7664417305929,0,57758810042799,[(85, 7045647732645),(53, -11221029249265)],[117,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,7941124319611,0,59419052124891,[(117, -1660242082092),(87, 8454777279174),(55, -13465235099118)],[119,127,247,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,3831181887614,0,30649455100912,[(119, 28769597023979),(95, 9863906825703),(63, -15709440948971)],[127,255]⟩] (List.replicate 87 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,5519071978526,0,40042633396211,[(87, 22987091325684)],[215,223,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,1409129546529,0,11273036372232,[(215, 28769597023979),(95, 26818273213298)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨25,4109942431997,0,32879539455976,[(215, 9863906825703),(119, 26818273213298)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,0,0,0,[(247, 32879539455976),(223, 11273036372232),(127, 30649455100912)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,215,223,247]⟩
def initial : Sparse.Cells := [(26, 102, 364069094955120),(25, 23, -526725923250898),(24, 19, -165375604939378),(23, 5, -158361982317691),(22, 60, -1753213781469180),(21, 18, -900412392901086),(20, 3, -140565231955293),(19, 14, -526317432727754),(18, 5, -273297438946111),(17, 1, -50467626326143),(16, 28, -542567051260616),(15, 10, -389190531158096),(14, 2, -74701194863265),(13, 9, -135426135568091),(12, 4, -131672779823973),(11, 1, -32512926780626),(10, 9, -255131150849491),(9, 4, -176562160554498),(8, 1, -41490802926731),(7, 5, -121180443047283),(6, 2, -44318435922064),(5, 3, -114962579546967),(4, 1, -36740315420213),(3, 2, -68978090514046),(2, 1, -33935631229659),(1, 1, -33935631229659),(0, 1, -33937684760361)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,47,[]⟩,⟨5,18,[]⟩,⟨7,18,[]⟩]
def batchB003 : List Choice := [⟨11,27,[]⟩,⟨15,10,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,2,[]⟩,⟨37,8,[]⟩,⟨39,6,[]⟩,⟨47,4,[]⟩,⟨53,3,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨117,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R08328

namespace NOTTKernel.R08328
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08328

namespace NOTTKernel.R08328
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08328

namespace NOTTKernel.R08328
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08328

namespace NOTTKernel.R08328
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08328

namespace NOTTKernel.R08328
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08328

namespace NOTTKernel.R08328
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R08328

namespace NOTTKernel.R08328
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,21,87],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08328
