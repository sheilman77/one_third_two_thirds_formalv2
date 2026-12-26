import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09914
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,15,15,79],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10011729062465,[],[[305152029892600000,4,1,2],[1413616778478000000000,5,2,3],[62817559545100000,4,4,5],[24533436635730000,7,5,6],[20432585067370000000,1,7],[411551289644000000000,5,6,7],[14661328080000000,1,0],[14661328080000000,1,1],[14661328080000000,1,2],[14661328080000000,1,3],[14661328080000000,1,4],[14661328080000000,1,5],[14661328080000000,1,6]]⟩
def wire : List Int := (([8,7,-16931543761184,21,0,0,0,2275672114150,0,0,1,1,0,3909973437582,0,1,0,-1634301323432,2,1,0,-999464995345,0,1,0,3275137109495,3,2,1,680567511436,0,2,2,-3360065013562,1,6458811852292,5,2,1,3910643368983,0,1,1,-1339862802,7,3,1,681237442837] ++ [0,2,5,9688217778438,3,-2009794203,13,3,1,5322794014653,0,1,5,-4236451937010,15,4,1,3160449129082,0,2,13,8649379542284,7,-9916846744980,19,3,1,5194599829,0,1,3,2026118734821,23,4,1,5864531230,0,2,19,-2679725604,7,2701491646428,31,5,1,2485076217475,0,2]) ++ ([23,-12396058431225,15,3376864558035,47,5,1,678305177223,0,1,15,12410719759295,63,6,1,2932265616,0,2,47,4052237469642,31,14892863711154,79,5,1,4789224080559,0,1,15,-8143874757385,95,6,1,4113851168952,0,2,79,4052237469642,31,-9772649708862,111,6,1,2307080128700,0,2,79,14892863711154] ++ ([47,-9772649708862,127,7,1,1631707217093,0,3,111,4727610381249,95,17375007663013,63,-11401424660339,207,6,1,3157516863466,0,1,79,9790243302558,223,7,1,2482143951859,0,2,207,4727610381249,95,11421950519651,239,7,1,675372911607,0,2,207,17375007663013,111,11421950519651,255,8,1,0,0,3] ++ [239,5402983292856,223,19857151614872,127,13053657736744])))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,47,63,79,95,111,127,207,223,239,255],21,255,-16931543761184,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2275672114150,0,6087549461484,[],[0,1,2,3,5,7,13,15,19,23,31,47,63,79,95,111,127,207,223,239,255]⟩] [⟨1,3909973437582,0,12631289217843,[(0, -1634301323432)],[1,3,5,7,13,15,19,23,31,47,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,-999464995345,0,2812412351989,[(0, 3275137109495)],[2,3,7,15,19,23,31,47,63,79,95,111,127,207,223,239,255]⟩] [⟨3,680567511436,0,6172477365551,[(2, -3360065013562),(1, 6458811852292)],[3,7,15,19,23,31,47,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3910643368983,0,16538747781200,[(1, -1339862802)],[5,7,13,15,23,31,47,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,681237442837,0,6850530002762,[(5, 9688217778438),(3, -2009794203)],[7,15,23,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5322794014653,0,26764569847626,[(5, -4236451937010)],[13,15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,3160449129082,0,18115190305342,[(13, 8649379542284),(7, -9916846744980)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨8,5194599829,0,4146358630730,[(3, 2026118734821)],[19,23,31,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨9,5864531230,0,4149038356334,[(19, -2679725604),(7, 2701491646428)],[23,31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,2485076217475,0,16545096787559,[(23, -12396058431225),(15, 3376864558035)],[31,63,95,127,223,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,678305177223,0,5704470546047,[(15, 12410719759295)],[47,63,111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,2932265616,0,1652233076405,[(47, 4052237469642),(31, 14892863711154)],[63,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,4789224080559,0,31717797523661,[(15, -8143874757385)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,4113851168952,0,30428665399757,[(79, 4052237469642),(31, -9772649708862)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,2307080128700,0,16824933812507,[(79, 14892863711154),(47, -9772649708862)],[111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,1631707217093,0,13053657736744,[(111, 4727610381249),(95, 17375007663013),(63, -11401424660339)],[127,255]⟩]) (HAppend.hAppend (List.replicate 79 (default : Site)) (HAppend.hAppend [⟨17,3157516863466,0,22777990955869,[(79, 9790243302558)],[207,223,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,2482143951859,0,19857151614872,[(207, 4727610381249),(95, 11421950519651)],[223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,675372911607,0,5402983292856,[(207, 17375007663013),(111, 11421950519651)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,0,0,0,[(239, 5402983292856),(223, 19857151614872),(127, 13053657736744)],[255]⟩]))))))).toArray,[3,5,7,13,15,19,23,31,47,63,79,95,111,127,207,223,239]⟩
def initial : Sparse.Cells := [(20, 63, 76204961499590),(19, 12, -40724522689375),(18, 17, -279524469284517),(17, 4, -75325815051353),(16, 34, -449777786542910),(15, 8, -126274342447282),(14, 13, -371594452513623),(13, 4, -114486788261585),(12, 13, -67386453666759),(11, 4, -32268410194865),(10, 9, -185362766750848),(9, 5, -54978643594818),(8, 2, -25071267427933),(7, 4, -81911289232045),(6, 1, -22803636884428),(5, 3, -38006491654961),(4, 1, -18567184947418),(3, 2, -29123504897575),(2, 1, -13656406651689),(1, 1, -18565845084616),(0, 1, -16931543761184)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,69,[]⟩,⟨5,16,[]⟩]
def batchB002 : List Choice := [⟨7,17,[]⟩,⟨13,5,[]⟩,⟨15,4,[]⟩,⟨19,22,[]⟩,⟨23,8,[]⟩,⟨31,2,[]⟩,⟨47,4,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R09914

namespace NOTTKernel.R09914
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09914

namespace NOTTKernel.R09914
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09914

namespace NOTTKernel.R09914
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09914

namespace NOTTKernel.R09914
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09914

namespace NOTTKernel.R09914
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09914

namespace NOTTKernel.R09914
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R09914

namespace NOTTKernel.R09914
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,15,15,79],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09914
