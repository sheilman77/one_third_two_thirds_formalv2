import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00885
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,31,35],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10079751858512,[],[[49203833255580000,7,4,5],[2295730760114000000000,5,5,7],[7961667444250000,25,6,20000,159707],[131232628272150000000,25,7,20,173],[99689823140000000,1,0],[99689823140000000,1,1],[99689823140000000,1,2],[99689823140000000,1,3],[99689823140000000,1,4],[99689823140000000,1,5],[99689823140000000,1,6],[99689823140000000,1,7]]⟩
def wire : List Int := (([8,4,-22802898909652,28,0,0,0,2863637772839,0,0,1,1,1,2853668790525,0,1,0,9968982314,2,1,1,6372360826207,0,1,0,-3508723053368,3,2,1,6362391843893,0,2,2,19937964628,1,-7017446106736,5,2,1,2843699808211,0,1,1,19937964628,7,3,1,6352422861579] ++ ([0,2,5,-10526169160104,3,29906946942,9,2,1,2843699808211,0,1,1,19937964628,11,3,1,6352422861579,0,2,9,-10526169160104,3,29906946942,13,3,1,2833730825897,0,2,9,29906946942,5,29906946942,15,4,1,6342453879265,0,3,13,-14034892213472,11,39875929256,7,39875929256,23,4] ++ [1,199109278140,0,1,7,24613254333756,31,5,1,189140295826,0,2,23,49844911570,15,30766567917195,34,2,1,6691313649223,0,1,2,-637905646032,35,3,1,6681344666909,0,2,34,29906946942,3,-956858469048,39,4,1,6671375684595,0,2,35,39875929256,7,-1275811292064,43,4,1,6671375684595])) ++ ([0,2,35,39875929256,11,-1275811292064,47,5,1,6661406702281,0,3,43,49844911570,39,49844911570,15,-1594764115080,55,5,1,518062101156,0,2,39,30766567917195,23,-1594764115080,63,6,1,508093118842,0,3,55,59813893884,47,36919881500634,31,-1913716938096,95,6,1,19937964627,0,1,31,1015213987194] ++ ([127,7,1,338890787643,0,2,95,-2232669761112,63,1184416318393,163,4,1,6342453879266,0,1,35,1355563150572,167,5,1,6332484896952,0,2,163,49844911570,39,1694453938215,171,5,1,6332484896952,0,2,163,49844911570,43,1694453938215,175,6,1,6322515914638,0,3,171,59813893884,167,59813893884] ++ [47,2033344725858,183,6,1,179171313513,0,2,167,36919881500634,55,2033344725858,191,7,1,169202331199,0,3,183,69782876198,175,43073195084073,63,2372235513501,255,8,1,0,0,2,191,1353618649592,127,2711126301144])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,163,167,171,175,183,191,255],28,255,-22802898909652,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2863637772839,0,15660507559390,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,163,167,171,175,183,191,255]⟩] (HAppend.hAppend [⟨1,2853668790525,0,15650538577076,[(0, 9968982314)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,163,167,171,175,183,191,255]⟩] [⟨2,6372360826207,0,26206614684122,[(0, -3508723053368)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,95,127,163,167,171,175,183,191,255]⟩])) (HAppend.hAppend [⟨3,6362391843893,0,26186676719494,[(2, 19937964628),(1, -7017446106736)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,163,167,171,175,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2843699808211,0,15630600612448,[(1, 19937964628)],[5,7,13,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6352422861579,0,26156769772552,[(5, -10526169160104),(3, 29906946942)],[7,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,2843699808211,0,18255253177891,[(1, 19937964628)],[9,11,13,15,31,43,47,63,95,127,171,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,6352422861579,0,32300114373677,[(9, -10526169160104),(3, 29906946942)],[11,15,31,43,47,63,95,127,171,175,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,2833730825897,0,18225346230949,[(9, 29906946942),(5, 29906946942)],[13,15,31,47,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,6342453879265,0,32260238444421,[(13, -14034892213472),(11, 39875929256),(7, 39875929256)],[15,31,47,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,199109278140,0,1543515438796,[(7, 24613254333756)],[23,31,55,63,95,127,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,189140295826,0,1493670527226,[(23, 49844911570),(15, 30766567917195)],[31,63,95,127,191,255]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,6691313649223,0,34293097045041,[(2, -637905646032)],[34,35,39,43,47,55,63,127,163,167,171,175,183,191,255]⟩] [⟨13,6681344666909,0,34263190098099,[(34, 29906946942),(3, -956858469048)],[35,39,43,47,55,63,127,163,167,171,175,183,191,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,6671375684595,0,34223314168843,[(35, 39875929256),(7, -1275811292064)],[39,47,55,63,127,167,175,183,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨15,6671375684595,0,40695580575297,[(35, 39875929256),(11, -1275811292064)],[43,47,63,127,171,175,191,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨16,6661406702281,0,40645735663727,[(43, 49844911570),(39, 49844911570),(15, -1594764115080)],[47,63,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,518062101156,0,3456746251648,[(39, 30766567917195),(23, -1594764115080)],[55,63,127,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,508093118842,0,3725854163093,[(55, 59813893884),(47, 36919881500634),(31, -1913716938096)],[63,127,191,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,19937964627,0,478456540032,[(31, 1015213987194)],[95,127,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨20,338890787643,0,2711126301144,[(95, -2232669761112),(63, 1184416318393)],[127,255]⟩] (List.replicate 35 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,6342453879266,0,38393127937994,[(35, 1355563150572)],[163,167,171,175,183,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,6332484896952,0,38343283026424,[(163, 49844911570),(39, 1694453938215)],[167,175,183,191,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨23,6332484896952,0,44486627627549,[(163, 49844911570),(43, 1694453938215)],[171,175,191,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,6322515914638,0,44426813733665,[(171, 59813893884),(167, 59813893884),(47, 2033344725858)],[175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,179171313513,0,1423401525790,[(167, 36919881500634),(55, 2033344725858)],[183,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,169202331199,0,1353618649592,[(183, 69782876198),(175, 43073195084073),(63, 2372235513501)],[191,255]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨27,0,0,0,[(191, 1353618649592),(127, 2711126301144)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,163,167,171,175,183,191]⟩
def initial : Sparse.Cells := [(27, 147, 1152551145080080),(26, 96, 808704614024100),(25, 18, 88370835154290),(24, 38, -1075459286344344),(23, 9, -248537060799448),(22, 9, -248537060799448),(21, 3, -80868708180956),(20, 51, 75631699336804),(19, 11, -10051725734460),(18, 40, 62866139707776),(17, 9, -13671140084690),(16, 20, -620128709352520),(15, 6, -177984610982492),(14, 6, -177984610982492),(13, 3, -84935397632672),(12, 1, -26949527609052),(11, 11, -21219079593594),(10, 3, -15501644260128),(9, 8, -251999513405736),(8, 2, -45486170031536),(7, 3, -89341407261396),(6, 1, -22772991962710),(5, 3, -89341407261396),(4, 1, -22772991962710),(3, 2, -56102060032466),(2, 1, -26311621963020),(1, 1, -22792929927338),(0, 1, -22802898909652)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,7,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,4,[]⟩,⟨7,2,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,14,[]⟩,⟨31,4,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨163,0,[]⟩,⟨167,0,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00885

namespace NOTTKernel.R00885
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00885

namespace NOTTKernel.R00885
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00885

namespace NOTTKernel.R00885
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00885

namespace NOTTKernel.R00885
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00885

namespace NOTTKernel.R00885
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00885

namespace NOTTKernel.R00885
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,31,35],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00885
