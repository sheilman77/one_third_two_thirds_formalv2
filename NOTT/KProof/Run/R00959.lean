import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00959
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,31,159],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10066432934026,[],[[50000000000000000,7,6,7],[2179967236153000000000,5,7,8],[141001638192350000000,26,8,20,177],[73814371140000000,1,0],[73814371140000000,1,1],[73814371140000000,1,2],[73814371140000000,1,3],[73814371140000000,1,4],[73814371140000000,1,5],[73814371140000000,1,6],[73814371140000000,1,7],[73814371140000000,1,8]]⟩
def wire : List Int := (([9,4,-23714053430518,28,0,0,0,2886465697873,0,0,1,1,1,2879084260759,0,1,0,7381437114,2,1,1,2879084260759,0,1,0,7381437114,3,2,1,2871702823645,0,2,2,14762874228,1,14762874228,5,2,1,2871702823645,0,1,1,14762874228,7,3,1,2864321386531] ++ ([0,2,5,22144311342,3,22144311342,9,2,1,2871702823645,0,1,1,14762874228,11,3,1,2864321386531,0,2,9,22144311342,3,22144311342,13,3,1,2864321386531,0,2,9,22144311342,5,22144311342,15,4,1,2856939949417,0,3,13,29525748456,11,29525748456,7,29525748456,23,4] ++ [1,2856939949417,0,1,7,29525748456,31,5,1,6272275748456,0,2,23,-17076678995195,15,-17076678995195,35,3,1,2864321386531,0,1,3,22144311342,39,4,1,2856939949417,0,2,35,29525748456,7,29525748456,43,4,1,2856939949417,0,2,35,29525748456,11,29525748456,47,5,1,2849558512303])) ++ ([0,3,43,36907185570,39,36907185570,15,36907185570,55,5,1,2849558512303,0,2,39,36907185570,23,36907185570,63,6,1,6264894311342,0,3,55,-20492014794234,47,-20492014794234,31,44288622684,95,6,1,22144311342,0,1,31,37500788622684,127,7,1,14762874228,0,2,95,51670059798,63,43750920059798] ++ ([159,6,1,6904959839036,0,1,31,-3796104543480,191,7,1,6897578401922,0,2,159,51670059798,63,-4428788634060,223,7,1,654828401922,0,2,159,43750920059798,95,-4428788634060,255,8,1,647446964808,0,3,223,59051496912,191,50001051496912,127,-5061472724640,415,7,1,6257512874228,0,1,159,4532128753656] ++ [447,8,1,6250131437114,0,2,415,59051496912,191,5179575718464,479,8,1,7381437114,0,2,415,50001051496912,223,5179575718464,511,9,1,0,0,3,479,66432934026,447,56251182934026,255,5827022683272])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,415,447,479,511],28,511,-23714053430518,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2886465697873,0,21315144017059,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend [⟨1,2879084260759,0,21307762579945,[(0, 7381437114)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,415,447,479,511]⟩] [⟨2,2879084260759,0,21307762579945,[(0, 7381437114)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend [⟨3,2871702823645,0,21292999705717,[(2, 14762874228),(1, 14762874228)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2871702823645,0,21292999705717,[(1, 14762874228)],[5,7,13,15,23,31,39,47,55,63,95,127,159,191,223,255,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2864321386531,0,21270855394375,[(5, 22144311342),(3, 22144311342)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,2871702823645,0,21292999705717,[(1, 14762874228)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2864321386531,0,21270855394375,[(9, 22144311342),(3, 22144311342)],[11,15,31,43,47,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,2864321386531,0,21270855394375,[(9, 22144311342),(5, 22144311342)],[13,15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2856939949417,0,21241329645919,[(13, 29525748456),(11, 29525748456),(7, 29525748456)],[15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,2856939949417,0,21241329645919,[(7, 29525748456)],[23,31,55,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,6272275748456,0,38318008641114,[(23, -17076678995195),(15, -17076678995195)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,2864321386531,0,24090888158222,[(3, 22144311342)],[35,39,43,47,55,63,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,2856939949417,0,24061362409766,[(35, 29525748456),(7, 29525748456)],[39,47,55,63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,2856939949417,0,24061362409766,[(35, 29525748456),(11, 29525748456)],[43,47,63,127,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨15,2849558512303,0,24024455224196,[(43, 36907185570),(39, 36907185570),(15, 36907185570)],[47,63,127,191,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨16,2849558512303,0,24024455224196,[(39, 36907185570),(23, 36907185570)],[55,63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,6264894311342,0,44516470018430,[(55, -20492014794234),(47, -20492014794234),(31, 44288622684)],[63,127,191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨18,22144311342,0,817220018430,[(31, 37500788622684)],[95,127,223,255,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,14762874228,0,765549958632,[(95, 51670059798),(63, 43750920059798)],[127,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨20,6904959839036,0,48996928712288,[(31, -3796104543480)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,6897578401922,0,55828074180184,[(159, 51670059798),(63, -4428788634060)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,654828401922,0,5246008652490,[(159, 43750920059798),(95, -4428788634060)],[223,255,479,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,647446964808,0,5827022683272,[(223, 59051496912),(191, 50001051496912),(127, -5061472724640)],[255,511]⟩] (List.replicate 159 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,6257512874228,0,50067484430938,[(159, 4532128753656)],[415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,6250131437114,0,56251182934026,[(415, 59051496912),(191, 5179575718464)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,7381437114,0,66432934026,[(415, 50001051496912),(223, 5179575718464)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,0,0,0,[(479, 66432934026),(447, 56251182934026),(255, 5827022683272)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,415,447,479]⟩
def initial : Sparse.Cells := [(27, 210, 1512158048910792),(26, 33, 131695173337629),(25, 59, -2437338625836959),(24, 11, -439789832288367),(23, 118, -190799255146366),(22, 22, -92477226646244),(21, 48, -2246817994500896),(20, 11, -489643248578583),(19, 48, -9902948000346),(18, 11, -35377423750779),(17, 37, -1593877937119871),(16, 8, -188826654990464),(15, 18, -424859973728544),(14, 5, -118201195296890),(13, 5, -118201195296890),(12, 2, -47339529615668),(11, 11, -447886098600303),(10, 3, -70920717178134),(9, 8, -189121912475024),(8, 2, -47339529615668),(7, 3, -71009294423502),(6, 1, -23691909119176),(5, 3, -71009294423502),(4, 1, -23691909119176),(3, 2, -47383818238352),(2, 1, -23706671993404),(1, 1, -23706671993404),(0, 1, -23714053430518)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,4,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00959

namespace NOTTKernel.R00959
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00959

namespace NOTTKernel.R00959
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00959

namespace NOTTKernel.R00959
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00959

namespace NOTTKernel.R00959
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00959

namespace NOTTKernel.R00959
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00959

namespace NOTTKernel.R00959
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,31,159],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00959
