import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08937
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,31,47,175],7)
def packet : Insertion.Rows.Replay.Packet := ⟨22604400000000000,226168675560917434800,[1,1,1,2,1,3,2,5,1,4,9,2,7,16,9,25,7,23,48,7,30,78],[[3718338588073516680000000,0,6,7],[5896127370595316400000000,15],[119767930014053412000000000,32,8,100,997,9970,5],[138528401019372000000000,1,0],[138528401019372000000000,1,1],[138528401019372000000000,1,2],[138528401019372000000000,1,3],[138528401019372000000000,1,4],[138528401019372000000000,1,5],[138528401019372000000000,1,6],[138528401019372000000000,1,7],[138528401019372000000000,1,8],[1,33,5,0,176883821117859492000000000000],[1,34,5,1,176883821117859492000000000000],[1,33,7,0,176883821117859492000000000000],[1,34,7,1,58961273705953164000000000000],[1,33,15,0,176883821117859492000000000000],[1,34,15,1,35376764223571898400000000000],[1,33,21,0,176883821117859492000000000000],[1,34,21,1,176883821117859492000000000000],[1,33,23,0,353767642235718984000000000000],[1,34,23,1,88441910558929746000000000000],[1,33,31,0,530651463353578476000000000000],[1,34,31,1,58961273705953164000000000000],[1,33,47,0,176883821117859492000000000000],[1,34,47,1,25269117302551356000000000000],[1,33,63,0,707535284471437968000000000000],[1,34,63,1,44220955279464873000000000000],[1,33,95,0,530651463353578476000000000000],[1,34,95,1,58961273705953164000000000000],[1,33,127,0,1238186747825016444000000000000],[1,34,127,1,49527469913000657760000000000],[1,33,175,0,176883821117859492000000000000],[1,34,175,1,25269117302551356000000000000],[1,33,191,0,884419105589297460000000000000],[1,34,191,1,38453004590839020000000000000],[1,33,255,0,2122605853414313904000000000000],[1,34,255,1,44220955279464873000000000000],[1,33,431,0,176883821117859492000000000000],[1,34,431,1,25269117302551356000000000000],[1,33,447,0,1061302926707156952000000000000],[1,34,447,1,35376764223571898400000000000],[1,33,511,0,3183908780121470856000000000000],[1,34,511,1,40819343334890652000000000000]]⟩
def wire : List Int := (([9,7,-3263882252226,22,0,0,0,535358981540,0,0,1,1,0,534746143327,0,1,0,612838213,2,1,0,534746143327,0,1,0,612838213,3,2,1,534133305114,0,2,2,1225676426,1,1225676426,5,2,1,534133305114,-7825194259430,1,1,1225676426,7,3,1,533520466901] ++ [-2608398086477,2,5,1838514639,3,1838514639,11,3,1,533520466901,0,1,3,1838514639,15,4,1,532907628688,-1565038851886,2,11,2451352852,7,2451352852,21,3,1,533520466901,-7825194259430,1,5,1838514639,23,4,1,532907628688,-3912597129715,2,21,2451352852,7,2451352852,31,5,1,532294790475,-2608398086477,2]) ++ ([23,3064191065,15,3064191065,43,4,1,532907628688,0,1,11,2451352852,47,5,1,532294790475,-1117884894205,2,43,3064191065,15,3064191065,63,6,1,531681952262,-1956298564858,2,47,3677029278,31,3677029278,95,6,1,531681952262,-2608398086477,1,31,3677029278,127,7,1,531069114049,-2191054392641,2,95,4289867491] ++ ([63,4289867491,175,6,1,531681952262,-1117884894205,1,47,1648639332225,191,7,1,531069114049,-1701129186833,2,175,4289867491,63,1649252170438,255,8,1,530456275836,-1956298564858,2,191,4902705704,127,4902705704,431,7,1,1225676426,-1117884894205,1,175,3713193930852,447,8,1,612838213,-1565038851886,2,431,4902705704,191,4243650206688] ++ [511,9,1,0,-1805814059869,2,447,5515543917,255,4774106482524])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,175,191,255,431,447,511],22,511,-3263882252226,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,535358981540,0,4796168658192,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,175,191,255,431,447,511]⟩] [⟨1,534746143327,0,4795555819979,[(0, 612838213)],[1,3,5,7,11,15,21,23,31,43,47,63,95,127,175,191,255,431,447,511]⟩]) (HAppend.hAppend [⟨2,534746143327,0,4795555819979,[(0, 612838213)],[2,3,7,11,15,23,31,43,47,63,95,127,175,191,255,431,447,511]⟩] (HAppend.hAppend [⟨3,534133305114,0,4794330143553,[(2, 1225676426),(1, 1225676426)],[3,7,11,15,23,31,43,47,63,95,127,175,191,255,431,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,534133305114,-7825194259430,4794330143553,[(1, 1225676426)],[5,7,15,21,23,31,47,63,95,127,175,191,255,431,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,533520466901,-2608398086477,4792491628914,[(5, 1838514639),(3, 1838514639)],[7,15,23,31,47,63,95,127,175,191,255,431,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,533520466901,0,4792491628914,[(3, 1838514639)],[11,15,31,43,47,63,95,127,175,191,255,431,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,532907628688,-1565038851886,4790040276062,[(11, 2451352852),(7, 2451352852)],[15,31,47,63,95,127,175,191,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,533520466901,-7825194259430,4792491628914,[(5, 1838514639)],[21,23,31,63,95,127,191,255,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,532907628688,-3912597129715,4790040276062,[(21, 2451352852),(7, 2451352852)],[23,31,63,95,127,191,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,532294790475,-2608398086477,4786976084997,[(23, 3064191065),(15, 3064191065)],[31,63,95,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨11,532907628688,0,4790040276062,[(11, 2451352852)],[43,47,63,127,175,191,255,431,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,532294790475,-1117884894205,4786976084997,[(43, 3064191065),(15, 3064191065)],[47,63,127,175,191,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨13,531681952262,-1956298564858,4783299055719,[(47, 3677029278),(31, 3677029278)],[63,127,191,255,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,531681952262,-2608398086477,4783299055719,[(31, 3677029278)],[95,127,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨15,531069114049,-2191054392641,4779009188228,[(95, 4289867491),(63, 4289867491)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨16,531681952262,-1117884894205,3723612180473,[(47, 1648639332225)],[175,191,255,431,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,531069114049,-1701129186833,4249165750605,[(175, 4289867491),(63, 1649252170438)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨18,530456275836,-1956298564858,4774106482524,[(191, 4902705704),(127, 4902705704)],[255,511]⟩] (List.replicate 175 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,1225676426,-1117884894205,10418249621,[(175, 3713193930852)],[431,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,612838213,-1565038851886,5515543917,[(431, 4902705704),(191, 4243650206688)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,0,-1805814059869,0,[(447, 5515543917),(255, 4774106482524)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,95,127,175,191,255,431,447]⟩
def initial : Sparse.Cells := [(21, 78, 46243637859706),(20, 30, 28596622201249),(19, 7, 6924810828887),(18, 48, -211675561820187),(17, 23, -75966462321404),(16, 7, -19067546687077),(15, 25, -135944429372575),(14, 9, -52734696626070),(13, 16, -83316979433776),(12, 7, -30608022012652),(11, 2, -6515507740192),(10, 9, -52767789889572),(9, 4, -28681403999244),(8, 1, -11085399482378),(7, 5, -24113963609910),(6, 2, -6520410445896),(5, 3, -17605809928275),(4, 1, -11087237997017),(3, 2, -6524087475174),(2, 1, -3263269414013),(1, 1, -3263269414013),(0, 1, -3263882252226)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,7,[]⟩,⟨5,68,[]⟩,⟨7,8,[]⟩,⟨11,4,[]⟩]
def batchB004 : List Choice := [⟨15,6,[]⟩,⟨21,17,[]⟩,⟨23,5,[]⟩,⟨31,4,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,2,[]⟩,⟨95,2,[]⟩,⟨127,1,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R08937

namespace NOTTKernel.R08937
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08937

namespace NOTTKernel.R08937
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08937

namespace NOTTKernel.R08937
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08937

namespace NOTTKernel.R08937
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08937

namespace NOTTKernel.R08937
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08937

namespace NOTTKernel.R08937
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R08937

namespace NOTTKernel.R08937
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,31,47,175],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08937
