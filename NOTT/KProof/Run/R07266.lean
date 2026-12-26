import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07266
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,63,3],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10048316838742,[],[[20133052949700000,4,6,7],[47896283176050000,7,7,8],[50090411528980000000,25,8,100,943],[53685376380000000,1,0],[53685376380000000,1,1],[53685376380000000,1,2],[53685376380000000,1,3],[53685376380000000,1,4],[53685376380000000,1,5],[53685376380000000,1,6],[53685376380000000,1,7],[53685376380000000,1,8]]⟩
def wire : List Int := (([9,1,-43873231902230,29,0,0,0,5057357991638,0,0,1,1,1,5051989454000,0,1,0,5368537638,2,1,1,5051989454000,0,1,0,5368537638,3,2,1,6237083034703,0,2,2,-2370187161406,1,-2370187161406,5,2,1,5046620916362,0,1,1,10737075276,7,3,1,6231714497065] ++ ([0,2,5,-3555280742109,3,16105612914,11,3,1,6231714497065,0,1,3,16105612914,15,4,1,6226345959427,0,2,11,21474150552,7,21474150552,21,3,1,5041252378724,0,1,5,16105612914,23,4,1,6226345959427,0,2,21,-4740374322812,7,21474150552,31,5,1,6235634284337,0,2] ++ [23,-46441624550,15,-46441624550,47,5,1,6220977421789,0,1,15,26842688190,63,6,1,6244922609247,0,2,47,-143671124748,31,-55729949460,95,6,1,6014278354655,0,1,31,1328135578092,127,7,1,6023566679565,0,2,95,-65018274370,63,1549491507774,191,7,1,446137302613,0,1,63,40591497146438])) ++ ([255,8,1,224781372931,0,2,191,1770847437456,127,46390282453072,259,3,1,6012301661772,0,1,3,674344118793,263,4,1,6006933124134,0,2,259,21474150552,7,899125491724,267,4,1,6006933124134,0,2,259,21474150552,11,899125491724,271,5,1,6001564586496,0,3,267,26842688190,263,26842688190] ++ ([15,1123906864655,279,5,1,6001564586496,0,2,263,26842688190,23,1123906864655,287,6,1,6010852911406,0,3,279,-55729949460,271,-55729949460,31,1348688237586,303,6,1,5996196048858,0,2,271,32211225828,47,1348688237586,319,7,1,6020141236316,0,3,303,-167616312206,287,-65018274370,63,1573469610517,351,7] ++ [1,5789496981724,0,2,287,1549491507774,95,1573469610517,383,8,1,5798785306634,0,3,351,-74306599280,319,1770847437456,127,1798250983448,447,8,1,221355929682,0,2,319,46390282453072,191,1798250983448,511,9,1,0,0,3,447,1992203367138,383,52189067759706,255,2023032356379])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,259,263,267,271,279,287,303,319,351,383,447,511],29,511,-43873231902230,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5057357991638,0,39571616826030,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,259,263,267,271,279,287,303,319,351,383,447,511]⟩] (HAppend.hAppend [⟨1,5051989454000,0,39566248288392,[(0, 5368537638)],[1,3,5,7,11,15,21,23,31,47,63,95,127,191,255,259,263,267,271,279,287,303,319,351,383,447,511]⟩] [⟨2,5051989454000,0,41932515662526,[(0, 5368537638)],[2,3,7,11,15,23,31,47,63,95,127,191,255,259,263,267,271,279,287,303,319,351,383,447,511]⟩])) (HAppend.hAppend [⟨3,6237083034703,0,44302702823932,[(2, -2370187161406),(1, -2370187161406)],[3,7,11,15,23,31,47,63,95,127,191,255,259,263,267,271,279,287,303,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5046620916362,0,39555511213116,[(1, 10737075276)],[5,7,15,21,23,31,47,63,95,127,191,255,263,271,279,287,303,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6231714497065,0,44286597211018,[(5, -3555280742109),(3, 16105612914)],[7,15,23,31,47,63,95,127,191,255,263,271,279,287,303,319,351,383,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,6231714497065,0,44286597211018,[(3, 16105612914)],[11,15,31,47,63,95,127,191,255,267,271,287,303,319,351,383,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,6226345959427,0,44265123060466,[(11, 21474150552),(7, 21474150552)],[15,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,5041252378724,0,39539405600202,[(5, 16105612914)],[21,23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6226345959427,0,44279779923014,[(21, -4740374322812),(7, 21474150552)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6235634284337,0,44326221547564,[(23, -46441624550),(15, -46441624550)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,6220977421789,0,44238280372276,[(15, 26842688190)],[47,63,127,191,255,303,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,6244922609247,0,44381951497024,[(47, -143671124748),(31, -55729949460)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,6014278354655,0,48348296535081,[(31, 1328135578092)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨14,6023566679565,0,48413314809451,[(95, -65018274370),(63, 1549491507774)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,446137302613,0,3790454350586,[(63, 40591497146438)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,224781372931,0,2023032356379,[(191, 1770847437456),(127, 46390282453072)],[255,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,6012301661772,0,48295397572574,[(3, 674344118793)],[259,263,267,271,279,287,303,319,351,383,447,511]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,6006933124134,0,48273923422022,[(259, 21474150552),(7, 899125491724)],[263,271,279,287,303,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,6006933124134,0,48273923422022,[(259, 21474150552),(11, 899125491724)],[267,271,287,303,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨20,6001564586496,0,48247080733832,[(267, 26842688190),(263, 26842688190),(15, 1123906864655)],[271,287,303,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,6001564586496,0,48261737596380,[(263, 26842688190),(23, 1123906864655)],[279,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,6010852911406,0,48317467545840,[(279, -55729949460),(271, -55729949460),(31, 1348688237586)],[287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,5996196048858,0,48214869508004,[(271, 32211225828),(47, 1348688237586)],[303,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨24,6020141236316,0,48382485820210,[(303, -167616312206),(287, -65018274370),(63, 1573469610517)],[319,383,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,5789496981724,0,52114761160426,[(287, 1549491507774),(95, 1573469610517)],[351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,5798785306634,0,52189067759706,[(351, -74306599280),(319, 1770847437456),(127, 1798250983448)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨27,221355929682,0,1992203367138,[(319, 46390282453072),(191, 1798250983448)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨28,0,0,0,[(447, 1992203367138),(383, 52189067759706),(255, 2023032356379)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,259,263,267,271,279,287,303,319,351,383,447]⟩
def initial : Sparse.Cells := [(28, 245, 1276139605490049),(27, 79, -2526105658281),(26, 129, -5649561315292007),(25, 41, -1803705538734338),(24, 65, -2957088351310332),(23, 19, -861169389806298),(22, 32, -1458419653723485),(21, 9, -411986813401308),(20, 14, -636305185665769),(19, 4, -181730103356026),(18, 5, -228243384895727),(17, 2, -91127412814410),(16, 37, -36398977751662),(15, 14, -85981627565901),(14, 23, -1042185710730801),(13, 9, -409030839754274),(12, 14, -654262587616033),(11, 5, -232058602490051),(10, 9, -420984059957102),(9, 4, -188373269405151),(8, 1, -43841020676402),(7, 5, -232192815931001),(6, 2, -92443889826168),(5, 3, -139856296857593),(4, 1, -43857126289316),(3, 2, -92476101051996),(2, 1, -43867863364592),(1, 1, -43867863364592),(0, 1, -43873231902230)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,2,[1]⟩,⟨255,0,[]⟩,⟨259,0,[]⟩,⟨263,0,[]⟩,⟨267,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07266

namespace NOTTKernel.R07266
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07266

namespace NOTTKernel.R07266
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07266

namespace NOTTKernel.R07266
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07266

namespace NOTTKernel.R07266
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07266

namespace NOTTKernel.R07266
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07266

namespace NOTTKernel.R07266
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,63,3],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07266
