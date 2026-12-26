import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00922
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,23,43],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10035875165465,[],[[114545601618100000,3,3,4,3],[44272719919100000,7,4,5],[1914075510368000000000,5,5,7],[125659824077100000000,25,7,20,173],[44843956830000000,1,0],[44843956830000000,1,1],[44843956830000000,1,2],[44843956830000000,1,3],[44843956830000000,1,4],[44843956830000000,1,5],[44843956830000000,1,6],[44843956830000000,1,7]]⟩
def wire : List Int := (([8,4,-19968599004143,26,0,0,0,2549071647004,0,0,1,1,1,2651114660826,0,1,0,-102043013822,2,1,1,2544587251321,0,1,0,4484395683,3,2,1,5661104229101,0,2,2,-6233033955560,1,-6019979136550,5,2,1,2646630265143,0,1,1,8968791366,7,3,1,5656619833418] ++ ([0,2,5,-9029968704825,3,13453187049,9,2,1,1394646839458,0,1,1,2512935642736,11,3,1,4404636407733,0,2,9,-9029968704825,3,3769403464104,13,3,1,1390162443775,0,2,9,13453187049,5,3769403464104,15,4,1,4400152012050,0,3,13,-12039958273100,11,17937582732,7,5025871285472,23,4] ++ [1,1269921008417,0,1,7,17546795300004,31,5,1,13453187049,0,2,23,6282339106840,15,21933494125005,35,3,1,6255740804592,0,1,3,-1783909726473,39,4,1,6251256408909,0,2,35,17937582732,7,-2378546301964,43,4,1,4999272983224,0,2,35,5025871285472,11,-2378546301964,47,5,1,4994788587541])) ++ ([0,3,43,22421978415,39,6282339106840,15,-2973182877455,55,5,1,1864557583908,0,2,39,21933494125005,23,-2973182877455,63,6,1,608089762540,0,3,55,7538806928208,47,26320192950006,31,-3567819452946,87,5,1,1265436612734,0,1,23,22421978415,95,6,1,8968791366,0,2,87,7538806928208,31,26906374098] ++ ([119,6,1,1860073188225,0,2,87,-3567819452946,55,26906374098,127,7,1,603605366857,0,3,119,8795274749576,95,-4162456028437,63,31390769781,171,5,1,4395667616367,0,1,43,3018026834285,175,6,1,4391183220684,0,2,171,26906374098,47,3621632201142,191,7,1,4484395683,0,2,175,30706891775007] ++ [63,4225237567999,255,8,1,0,0,2,191,35875165464,127,4828842934856])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,171,175,191,255],26,255,-19968599004143,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2549071647004,0,13011174948385,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,171,175,191,255]⟩] (HAppend.hAppend [⟨1,2651114660826,0,13113217962207,[(0, -102043013822)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,171,175,191,255]⟩] [⟨2,2544587251321,0,18302846918850,[(0, 4484395683)],[2,3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,171,175,191,255]⟩])) (HAppend.hAppend [⟨3,5661104229101,0,24535880874410,[(2, -6233033955560),(1, -6019979136550)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,171,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2646630265143,0,14356232596526,[(1, 8968791366)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5656619833418,0,24522427687361,[(5, -9029968704825),(3, 13453187049)],[7,15,23,31,39,47,55,63,87,95,119,127,175,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,1394646839458,0,10600282319471,[(1, 2512935642736)],[9,11,13,15,31,43,47,63,95,127,171,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4404636407733,0,22644724988254,[(9, -9029968704825),(3, 3769403464104)],[11,15,31,43,47,63,95,127,171,175,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1390162443775,0,10586829132422,[(9, 13453187049),(5, 3769403464104)],[13,15,31,47,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,4400152012050,0,22626787405522,[(13, -12039958273100),(11, 17937582732),(7, 5025871285472)],[15,31,47,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1269921008417,0,6975632387357,[(7, 17546795300004)],[23,31,55,63,87,95,119,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,13453187049,0,693293280517,[(23, 6282339106840),(15, 21933494125005)],[31,63,95,127,191,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,6255740804592,0,33751351369408,[(3, -1783909726473)],[35,39,43,47,55,63,119,127,171,175,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,6251256408909,0,33733413786676,[(35, 17937582732),(7, -2378546301964)],[39,47,55,63,119,127,175,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,4999272983224,0,30603727661884,[(35, 5025871285472),(11, -2378546301964)],[43,47,63,127,171,175,191,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨15,4994788587541,0,30581305683469,[(43, 22421978415),(39, 6282339106840),(15, -2973182877455)],[47,63,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,1864557583908,0,11799919661671,[(39, 21933494125005),(23, -2973182877455)],[55,63,119,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,608089762540,0,4261112733463,[(55, 7538806928208),(47, 26320192950006),(31, -3567819452946)],[63,127,191,255]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨18,1265436612734,0,8205193834627,[(23, 22421978415)],[87,95,119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,8968791366,0,666386906419,[(87, 7538806928208),(31, 26906374098)],[95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨20,1860073188225,0,13624117684432,[(87, -3567819452946),(55, 26906374098)],[119,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,603605366857,0,4828842934856,[(119, 8795274749576),(95, -4162456028437),(63, 31390769781)],[127,255]⟩] (HAppend.hAppend (List.replicate 43 (default : Site)) [⟨22,4395667616367,0,30769673314569,[(43, 3018026834285)],[171,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨23,4391183220684,0,30742766940471,[(171, 26906374098),(47, 3621632201142)],[175,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨24,4484395683,0,35875165464,[(175, 30706891775007),(63, 4225237567999)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(191, 35875165464),(127, 4828842934856)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,171,175,191]⟩
def initial : Sparse.Cells := [(25, 122, 429306929500375),(24, 60, 298775186612498),(23, 23, -500181872910789),(22, 5, -109185989205385),(21, 62, -171009029001035),(20, 11, -111405116377617),(19, 14, -35603767634696),(18, 3, -28644853440604),(17, 37, -63635241317837),(16, 8, -72272055570959),(15, 18, -456319795196450),(14, 5, -124276123376810),(13, 5, -144307858187770),(12, 2, -55855589171481),(11, 11, -29871305093794),(10, 3, -28712119375849),(9, 8, -195474156038505),(8, 2, -33836522950675),(7, 3, -71336637870381),(6, 1, -17557706375229),(5, 3, -81352505275861),(4, 1, -20061673226599),(3, 2, -52287769718535),(2, 1, -19964114608460),(1, 1, -20070642017965),(0, 1, -19968599004143)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,8,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,8,[]⟩,⟨7,0,[]⟩,⟨9,8,[]⟩,⟨11,4,[]⟩,⟨13,6,[]⟩,⟨15,5,[]⟩,⟨23,10,[]⟩,⟨31,4,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,2,[]⟩,⟨95,1,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00922

namespace NOTTKernel.R00922
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00922

namespace NOTTKernel.R00922
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00922

namespace NOTTKernel.R00922
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00922

namespace NOTTKernel.R00922
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00922

namespace NOTTKernel.R00922
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00922

namespace NOTTKernel.R00922
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,23,43],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00922
