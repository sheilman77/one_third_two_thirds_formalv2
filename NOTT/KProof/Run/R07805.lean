import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07805
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,63,5],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10053446513770,[],[[20851035694300000,4,6,7],[47783914744750000,7,7,8],[50130981685820000000,25,8,100,943],[59385015300000000,1,0],[59385015300000000,1,1],[59385015300000000,1,2],[59385015300000000,1,3],[59385015300000000,1,4],[59385015300000000,1,5],[59385015300000000,1,6],[59385015300000000,1,7],[59385015300000000,1,8]]⟩
def wire : List Int := (([9,1,-42954407937424,26,0,0,0,5066544682350,0,0,1,1,1,5060606180820,0,1,0,5938501530,2,1,1,5060606180820,0,1,0,5938501530,3,2,1,5054667679290,0,2,2,11877003060,1,11877003060,5,2,1,6242336880271,0,1,1,-2363461398902,7,3,1,6236398378741] ++ ([0,2,5,17815504590,3,-3545192098353,15,4,1,6230459877211,0,1,7,23754006120,23,4,1,6230459877211,0,1,7,23754006120,31,5,1,6239700929667,0,2,23,-46205262280,15,-46205262280,47,5,1,6224521375681,0,1,15,29692507650,63,6,1,6248941982123,0,2,47,-146523638652] ++ [31,-55446314736,95,6,1,6010072517209,0,1,31,1377770474748,127,7,1,6019313569665,0,2,95,-64687367192,63,1607398887206,191,7,1,470273608095,0,1,63,40450678618196,255,8,1,240645195637,0,2,191,1837027299664,127,46229346992224,261,3,1,6001691684634,0,1,5,721935586911,263,4])) ++ ([1,5995753183104,0,2,261,23754006120,7,962580782548,271,5,1,5989814681574,0,2,263,29692507650,15,1203225978185,279,5,1,5989814681574,0,2,263,29692507650,23,1203225978185,287,6,1,5999055734030,0,3,279,-55446314736,271,-55446314736,31,1443871173822,303,6,1,5983876180044,0,2,271,35631009180] ++ ([47,1443871173822,319,7,1,6008296786486,0,3,303,-170944245094,287,-64687367192,63,1684516369459,351,7,1,5769427321572,0,2,287,1607398887206,95,1684516369459,383,8,1,5778668374028,0,3,351,-73928419648,319,1837027299664,127,1925161565096,447,8,1,229628412458,0,2,319,46229346992224,191,1925161565096,511,9] ++ [1,0,0,3,447,2066655712122,383,52008015366252,255,2165806760733])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,191,255,261,263,271,279,287,303,319,351,383,447,511],26,511,-42954407937424,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5066544682350,0,40822042176769,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,191,255,261,263,271,279,287,303,319,351,383,447,511]⟩] (HAppend.hAppend [⟨1,5060606180820,0,40816103675239,[(0, 5938501530)],[1,3,5,7,15,23,31,47,63,95,127,191,255,261,263,271,279,287,303,319,351,383,447,511]⟩] [⟨2,5060606180820,0,40816103675239,[(0, 5938501530)],[2,3,7,15,23,31,47,63,95,127,191,255,263,271,279,287,303,319,351,383,447,511]⟩])) (HAppend.hAppend [⟨3,5054667679290,0,40804226672179,[(2, 11877003060),(1, 11877003060)],[3,7,15,23,31,47,63,95,127,191,255,263,271,279,287,303,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,6242336880271,0,44367234275122,[(1, -2363461398902)],[5,7,15,23,31,47,63,95,127,191,255,261,263,271,279,287,303,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6236398378741,0,44349418770532,[(5, 17815504590),(3, -3545192098353)],[7,15,23,31,47,63,95,127,191,255,263,271,279,287,303,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,6230459877211,0,44325664764412,[(7, 23754006120)],[15,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,6230459877211,0,44340844318398,[(7, 23754006120)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,6239700929667,0,44387049580678,[(23, -46205262280),(15, -46205262280)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨9,6224521375681,0,44295972256762,[(15, 29692507650)],[47,63,127,191,255,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,6248941982123,0,44442495895414,[(47, -146523638652),(31, -55446314736)],[63,127,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨11,6010072517209,0,48330466385765,[(31, 1377770474748)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨12,6019313569665,0,48395153752957,[(95, -64687367192),(63, 1607398887206)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,470273608095,0,3991817277218,[(63, 40450678618196)],[191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨14,240645195637,0,2165806760733,[(191, 1837027299664),(127, 46229346992224)],[255,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨15,6001691684634,0,48214135982202,[(5, 721935586911)],[261,263,271,279,287,303,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,5995753183104,0,48190381976082,[(261, 23754006120),(7, 962580782548)],[263,271,279,287,303,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,5989814681574,0,48160689468432,[(263, 29692507650),(15, 1203225978185)],[271,287,303,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨18,5989814681574,0,48175869022418,[(263, 29692507650),(23, 1203225978185)],[279,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,5999055734030,0,48231315337154,[(279, -55446314736),(271, -55446314736),(31, 1443871173822)],[287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,5983876180044,0,48125058459252,[(271, 35631009180),(47, 1443871173822)],[303,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,6008296786486,0,48296002704346,[(303, -170944245094),(287, -64687367192),(63, 1684516369459)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,5769427321572,0,51934086946604,[(287, 1607398887206),(95, 1684516369459)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,5778668374028,0,52008015366252,[(351, -73928419648),(319, 1837027299664),(127, 1925161565096)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨24,229628412458,0,2066655712122,[(319, 46229346992224),(191, 1925161565096)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(447, 2066655712122),(383, 52008015366252),(255, 2165806760733)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,95,127,191,255,261,263,271,279,287,303,319,351,383,447]⟩
def initial : Sparse.Cells := [(25, 152, 876759426626380),(24, 48, 19983326882857),(23, 80, -3443729196492731),(22, 26, -1123679790589782),(21, 39, -1748824097485745),(20, 10, -447910471961310),(19, 20, -897551413077024),(18, 7, -314394157695766),(17, 7, -314394157695766),(16, 4, -179936183286701),(15, 1, -44589995247885),(14, 24, -11314769503354),(13, 9, -51463562413998),(12, 15, -669824657669692),(11, 6, -268383453473632),(10, 9, -415519669977762),(9, 3, -138097344851270),(8, 6, -276650076322120),(7, 3, -138186422374220),(6, 3, -138186422374220),(5, 3, -138257684392580),(4, 1, -45311930834796),(3, 2, -85873184865668),(2, 1, -42948469435894),(1, 1, -42948469435894),(0, 1, -42954407937424)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨261,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07805

namespace NOTTKernel.R07805
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07805

namespace NOTTKernel.R07805
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07805

namespace NOTTKernel.R07805
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07805

namespace NOTTKernel.R07805
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07805

namespace NOTTKernel.R07805
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07805

namespace NOTTKernel.R07805
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,63,5],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07805
