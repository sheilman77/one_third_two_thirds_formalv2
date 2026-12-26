import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09193
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,11,23,159],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10014164694730,[],[[29984831186270000,7,5,6],[324742796935300000,4,6,7],[37540889120200000000,32,8,100,997,9970,5],[15738549700000000,1,0],[15738549700000000,1,1],[15738549700000000,1,2],[15738549700000000,1,3],[15738549700000000,1,4],[15738549700000000,1,5],[15738549700000000,1,6],[15738549700000000,1,7],[15738549700000000,1,8]]⟩
def wire : List Int := (([9,7,-35256484533085,27,0,0,0,3768253606747,0,0,1,1,0,3766679751777,0,1,0,1573854970,2,1,0,3766679751777,0,1,0,1573854970,3,2,1,3765105896807,0,2,2,3147709940,1,3147709940,5,2,1,3765105896807,0,1,1,3147709940,7,3,1,3763532041837] ++ ([0,2,5,4721564910,3,4721564910,11,3,1,4745217777141,0,1,3,-2940335641002,15,4,1,4743643922171,0,2,11,6295419880,7,-3920447521336,21,3,1,3763532041837,0,1,5,4721564910,23,4,1,3998370943036,0,2,21,-939355604796,7,-939355604796,31,5,1,4978482823370,0,2] ++ [23,-4900559401670,15,-1174194505995,47,5,1,998313969440,0,1,15,18726649763655,63,6,1,1233152870639,0,2,47,-1409033407194,31,22471979716386,75,4,1,4258286315277,0,1,11,1947725847456,79,5,1,4256712460307,0,2,75,7869274850,15,2434657309320,95,6,1,4491551361506,0,2,79,-1409033407194])) ++ ([31,2921588771184,111,6,1,511382507576,0,2,79,22471979716386,47,2921588771184,127,7,1,746221408775,0,3,111,-1643872308393,95,26217309669117,63,3408520233048,151,5,1,7007812301251,0,1,23,-15047206791075,159,6,1,7987924181585,0,2,151,-5880671282004,31,-18056648149290,191,7,1,4242594228854,0,2] ++ ([159,26217309669117,63,-21066089507505,223,7,1,7500992719721,0,2,159,3408520233048,95,-21066089507505,255,8,1,3755662766990,0,3,223,29962639621848,191,3895451694912,127,-24075530865720,415,7,1,4232261414595,0,1,159,26289639368930,447,8,1,486931461864,0,2,415,29962639621848,191,30045302135920,479,8,1,3745329952731] ++ [0,2,415,3895451694912,223,30045302135920,511,9,1,0,0,3,479,33707969574579,447,4382383156776,255,33800964902910])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,151,159,191,223,255,415,447,479,511],27,511,-35256484533085,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3768253606747,0,25818795872120,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,151,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend [⟨1,3766679751777,0,25817222017150,[(0, 1573854970)],[1,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,151,159,191,223,255,415,447,479,511]⟩] [⟨2,3766679751777,0,25817222017150,[(0, 1573854970)],[2,3,7,11,15,23,31,47,63,75,79,95,111,127,151,159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend [⟨3,3765105896807,0,25814074307210,[(2, 3147709940),(1, 3147709940)],[3,7,11,15,23,31,47,63,75,79,95,111,127,151,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3765105896807,0,25814074307210,[(1, 3147709940)],[5,7,15,21,23,31,47,63,79,95,111,127,151,159,191,223,255,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3763532041837,0,25809352742300,[(5, 4721564910),(3, 4721564910)],[7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,415,447,479,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,4745217777141,0,29736095683516,[(3, -2940335641002)],[11,15,31,47,63,75,79,95,111,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,4743643922171,0,29729800263636,[(11, 6295419880),(7, -3920447521336)],[15,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,3763532041837,0,29766018980158,[(5, 4721564910)],[21,23,31,63,95,127,151,159,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,3998370943036,0,30705374584954,[(21, -939355604796),(7, -939355604796)],[23,31,63,95,127,151,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4978482823370,0,35605933986624,[(23, -4900559401670),(15, -1174194505995)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,998313969440,0,11003150499981,[(15, 18726649763655)],[47,63,111,127,191,255,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,1233152870639,0,13133954270238,[(47, -1409033407194),(31, 22471979716386)],[63,127,191,255,447,511]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨13,4258286315277,0,30561410720033,[(11, 1947725847456)],[75,79,95,111,127,223,255,479,511]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,4256712460307,0,30553541445183,[(75, 7869274850),(15, 2434657309320)],[79,95,111,127,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,4491551361506,0,35942743706307,[(79, -1409033407194),(31, 2921588771184)],[95,127,223,255,479,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,511382507576,0,8081561728797,[(79, 22471979716386),(47, 2921588771184)],[111,127,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,746221408775,0,9725434037190,[(111, -1643872308393),(95, 26217309669117),(63, 3408520233048)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨18,7007812301251,0,54753990865550,[(23, -15047206791075)],[151,159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,7987924181585,0,60634662147554,[(151, -5880671282004),(31, -18056648149290)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,4242594228854,0,34427685292696,[(159, 26217309669117),(63, -21066089507505)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,7500992719721,0,63753271710499,[(159, 3408520233048),(95, -21066089507505)],[223,255,479,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,3755662766990,0,33800964902910,[(223, 29962639621848),(191, 3895451694912),(127, -24075530865720)],[255,511]⟩] (List.replicate 159 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,4232261414595,0,34345022778624,[(159, 26289639368930)],[415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,486931461864,0,4382383156776,[(415, 29962639621848),(191, 30045302135920)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,3745329952731,0,33707969574579,[(415, 3895451694912),(223, 30045302135920)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,0,0,0,[(479, 33707969574579),(447, 4382383156776),(255, 33800964902910)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,151,159,191,223,255,415,447,479]⟩
def initial : Sparse.Cells := [(26, 180, 300683183776724),(25, 42, -1140981933108299),(24, 40, -190848098079441),(23, 13, -413294493193376),(22, 98, -3271011393924074),(21, 29, -1649642073890459),(20, 27, -978291077639929),(19, 13, -755059804989466),(18, 4, -204934415196544),(17, 42, -605999690829662),(16, 12, -182502816043039),(15, 16, -601835599810537),(14, 7, -254173793579539),(13, 2, -72488745523442),(12, 14, -269131045243914),(11, 5, -100240824334122),(10, 9, -364092871321296),(9, 4, -144745588032244),(8, 1, -35247041403265),(7, 5, -193874073152397),(6, 2, -76384197218354),(5, 3, -105741124209795),(4, 1, -35251762968175),(3, 2, -70503525936350),(2, 1, -35254910678115),(1, 1, -35254910678115),(0, 1, -35256484533085)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,19,[]⟩,⟨5,18,[]⟩,⟨7,16,[]⟩,⟨11,16,[]⟩,⟨15,14,[]⟩,⟨21,6,[]⟩]
def batchB006 : List Choice := [⟨23,5,[]⟩,⟨31,4,[]⟩,⟨47,14,[]⟩,⟨63,4,[]⟩,⟨75,7,[]⟩,⟨79,6,[]⟩,⟨95,2,[]⟩,⟨111,4,[]⟩,⟨127,1,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB006)⟩
end NOTTKernel.R09193

namespace NOTTKernel.R09193
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09193

namespace NOTTKernel.R09193
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09193

namespace NOTTKernel.R09193
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09193

namespace NOTTKernel.R09193
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09193

namespace NOTTKernel.R09193
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09193

namespace NOTTKernel.R09193
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB006)
end NOTTKernel.R09193

namespace NOTTKernel.R09193
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,11,23,159],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09193
