import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01341
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,23,63,31],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10027602595396,[],[[141741616032900000,3,6,7,6],[42254110550430000,7,7,8],[217858639231400000000,26,8,20,177],[30669550440000000,1,0],[30669550440000000,1,1],[30669550440000000,1,2],[30669550440000000,1,3],[30669550440000000,1,4],[30669550440000000,1,5],[30669550440000000,1,6],[30669550440000000,1,7],[30669550440000000,1,8]]⟩
def wire : List Int := (([9,4,-35822751868550,24,0,0,0,4384775380022,0,0,1,1,1,4381708424978,0,1,0,3066955044,2,1,1,4381708424978,0,1,0,3066955044,3,2,1,4378641469934,0,2,2,6133910088,1,6133910088,5,2,1,4378641469934,0,1,1,6133910088,7,3,1,4375574514890] ++ [0,2,5,9200865132,3,9200865132,9,2,1,4378641469934,0,1,1,6133910088,11,3,1,4375574514890,0,2,9,9200865132,3,9200865132,13,3,1,4375574514890,0,2,9,9200865132,5,9200865132,15,4,1,4372507559846,0,3,13,12267820176,11,12267820176,7,12267820176,23,4]) ++ ([1,4504327262757,0,1,7,-515010991468,31,5,1,5551486225444,0,2,23,-5235794813435,15,-5894893327990,63,6,1,5548419270400,0,1,31,18401730264,87,5,1,2952024444474,0,1,23,7761514091415,95,6,1,3999183407161,0,2,87,-6282953776122,31,9313816909698,127,7,1,3996116452117,0,2] ++ ([95,21468685308,63,10866119727981,191,7,1,1687131502912,0,1,63,27029014372416,255,8,1,134828684629,0,2,191,12418422546264,127,30890302139904,287,6,1,5416657540815,0,1,31,808972107774,319,7,1,5413590585771,0,2,287,21468685308,63,943800792403,351,7,1,3864354722532,0,2,287,10866119727981] ++ [95,943800792403,383,8,1,3861287767488,0,3,351,24535640352,319,12418422546264,127,1078629477032,447,8,1,1552302818283,0,2,319,30890302139904,191,1078629477032,511,9,1,0,0,3,447,13970725364547,383,34751589907392,255,1213458161661])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,287,319,351,383,447,511],24,511,-35822751868550,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4384775380022,0,33107180040962,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,287,319,351,383,447,511]⟩] [⟨1,4381708424978,0,33104113085918,[(0, 3066955044)],[1,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,287,319,351,383,447,511]⟩]) (HAppend.hAppend [⟨2,4381708424978,0,33104113085918,[(0, 3066955044)],[2,3,7,11,15,23,31,63,87,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend [⟨3,4378641469934,0,33097979175830,[(2, 6133910088),(1, 6133910088)],[3,7,11,15,23,31,63,87,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4378641469934,0,33097979175830,[(1, 6133910088)],[5,7,13,15,23,31,63,87,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4375574514890,0,33088778310698,[(5, 9200865132),(3, 9200865132)],[7,15,23,31,63,87,95,127,191,255,287,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,4378641469934,0,34805872167923,[(1, 6133910088)],[9,11,13,15,31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,4375574514890,0,34796671302791,[(9, 9200865132),(3, 9200865132)],[11,15,31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,4375574514890,0,34796671302791,[(9, 9200865132),(5, 9200865132)],[13,15,31,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4372507559846,0,34784403482615,[(13, 12267820176),(11, 12267820176),(7, 12267820176)],[15,31,63,95,127,191,255,287,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,4504327262757,0,33603789302166,[(7, -515010991468)],[23,31,63,87,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,5551486225444,0,40679296810605,[(23, -5235794813435),(15, -5894893327990)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,5548419270400,0,40660895080341,[(31, 18401730264)],[63,127,191,255,319,383,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨13,2952024444474,0,25842275210751,[(23, 7761514091415)],[87,95,127,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,3999183407161,0,32125228986873,[(87, -6282953776122),(31, 9313816909698)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,3996116452117,0,32103760301565,[(95, 21468685308),(63, 10866119727981)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,1687131502912,0,13631880707925,[(63, 27029014372416)],[191,255,447,511]⟩])) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨17,134828684629,0,1213458161661,[(191, 12418422546264),(127, 30890302139904)],[255,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,5416657540815,0,44882496189759,[(31, 808972107774)],[287,319,351,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,5413590585771,0,44861027504451,[(287, 21468685308),(63, 943800792403)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,3864354722532,0,34776125547744,[(287, 10866119727981),(95, 943800792403)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨21,3861287767488,0,34751589907392,[(351, 24535640352),(319, 12418422546264),(127, 1078629477032)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨22,1552302818283,0,13970725364547,[(319, 30890302139904),(191, 1078629477032)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨23,0,0,0,[(447, 13970725364547),(383, 34751589907392),(255, 1213458161661)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,287,319,351,383,447]⟩
def initial : Sparse.Cells := [(23, 141, 419963699438103),(22, 33, -365791594067142),(21, 72, -2170935451516011),(20, 25, -776753741146492),(19, 22, -896603469523495),(18, 11, -449262579812853),(17, 36, -50142159160815),(16, 11, -160639695868887),(15, 25, -798362664798432),(14, 14, -460231689435072),(13, 3, -85673541115017),(12, 11, -457958853965463),(11, 11, -458161272998367),(10, 3, -108958083389262),(9, 8, -286336658544880),(8, 2, -71608700276572),(7, 3, -107413050414858),(6, 1, -35813551003418),(5, 3, -107413050414858),(4, 1, -35813551003418),(3, 2, -71627102006836),(2, 1, -35819684913506),(1, 1, -35819684913506),(0, 1, -35822751868550)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,1,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R01341

namespace NOTTKernel.R01341
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01341

namespace NOTTKernel.R01341
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01341

namespace NOTTKernel.R01341
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01341

namespace NOTTKernel.R01341
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01341

namespace NOTTKernel.R01341
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R01341

namespace NOTTKernel.R01341
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,23,63,31],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01341
