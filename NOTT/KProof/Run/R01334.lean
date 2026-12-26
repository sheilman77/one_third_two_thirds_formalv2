import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01334
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,23,63,5],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10045598356252,[],[[19355073614900000,3,6,7,6],[47931478766840000,7,7,8],[50133013871670000000,25,8,100,943],[50664840280000000,1,0],[50664840280000000,1,1],[50664840280000000,1,2],[50664840280000000,1,3],[50664840280000000,1,4],[50664840280000000,1,5],[50664840280000000,1,6],[50664840280000000,1,7],[50664840280000000,1,8]]⟩
def wire : List Int := (([9,4,-43886303011166,30,0,0,0,5058899743417,0,0,1,1,1,5053833259389,0,1,0,5066484028,2,1,1,5053833259389,0,1,0,5066484028,3,2,1,5048766775361,0,2,2,10132968056,1,10132968056,5,2,1,6240103680111,0,1,1,-2372540841444,7,3,1,6235037196083] ++ ([0,2,5,15199452084,3,-3558811262166,9,2,1,5048766775361,0,1,1,10132968056,11,3,1,5043700291333,0,2,9,15199452084,3,15199452084,13,3,1,6235037196083,0,2,9,-3558811262166,5,15199452084,15,4,1,6229970712055,0,3,13,20265936112,11,-4745081682888,7,20265936112,23,4] ++ [1,6247970930517,0,1,7,-51734937736,31,5,1,6242904446489,0,2,23,25332420140,15,-64668672170,63,6,1,6237837962461,0,1,31,30398904168,87,5,1,6031353491879,0,1,23,1083087193190,95,6,1,6026287007851,0,2,87,30398904168,31,1299704631828,127,7,1,6021220523823,0,2])) ++ (([95,35465388196,63,1516322070466,191,7,1,441837433149,0,1,63,40572003705184,255,8,1,225219994511,0,2,191,1732939509104,127,46368004234496,261,3,1,6014883685600,0,1,5,675659983533,263,4,1,6009817201572,0,2,261,20265936112,7,900879978044,269,4,1,6009817201572,0,2,261,20265936112] ++ [13,900879978044,271,5,1,6004750717544,0,3,269,25332420140,263,25332420140,15,1126099972555,279,5,1,6022750936006,0,2,263,-64668672170,23,1126099972555,287,6,1,6017684451978,0,3,279,30398904168,271,-77602406604,31,1351319967066,319,7,1,6012617967950,0,2,287,35465388196,63,1576539961577,343,6]) ++ ([1,5806133497368,0,2,279,1299704631828,87,1351319967066,351,7,1,5801067013340,0,3,343,35465388196,287,1516322070466,95,1576539961577,383,8,1,5796000529312,0,3,351,40531872224,319,1732939509104,127,1801759956088,447,8,1,216617438638,0,2,319,46368004234496,191,1801759956088,511,9,1,0,0,3] ++ [447,1949556947742,383,52164004763808,255,2026979950599])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,261,263,269,271,279,287,319,343,351,383,447,511],30,511,-43886303011166,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5058899743417,0,39574368062292,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,261,263,269,271,279,287,319,343,351,383,447,511]⟩] (HAppend.hAppend [⟨1,5053833259389,0,39569301578264,[(0, 5066484028)],[1,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,261,263,269,271,279,287,319,343,351,383,447,511]⟩] [⟨2,5053833259389,0,39569301578264,[(0, 5066484028)],[2,3,7,11,15,23,31,63,87,95,127,191,255,263,271,279,287,319,343,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5048766775361,0,39559168610208,[(2, 10132968056),(1, 10132968056)],[3,7,11,15,23,31,63,87,95,127,191,255,263,271,279,287,319,343,351,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,6240103680111,0,44324516229208,[(1, -2372540841444)],[5,7,13,15,23,31,63,87,95,127,191,255,261,263,269,271,279,287,319,343,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,6235037196083,0,44309316777124,[(5, 15199452084),(3, -3558811262166)],[7,15,23,31,63,87,95,127,191,255,263,271,279,287,319,343,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,5048766775361,0,39559168610208,[(1, 10132968056)],[9,11,13,15,31,63,95,127,191,255,269,271,287,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,5043700291333,0,39543969158124,[(9, 15199452084),(3, 15199452084)],[11,15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,6235037196083,0,44309316777124,[(9, -3558811262166),(5, 15199452084)],[13,15,31,63,95,127,191,255,269,271,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,6229970712055,0,44289050841012,[(13, 20265936112),(11, -4745081682888),(7, 20265936112)],[15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,6247970930517,0,44379051933322,[(7, -51734937736)],[23,31,63,87,95,127,191,255,279,287,319,343,351,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,6242904446489,0,44353719513182,[(23, 25332420140),(15, -64668672170)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,6237837962461,0,44323320609014,[(31, 30398904168)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨13,6031353491879,0,48460848477459,[(23, 1083087193190)],[87,95,127,255,343,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,6026287007851,0,48430449573291,[(87, 30398904168),(31, 1299704631828)],[95,127,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,6021220523823,0,48394984185095,[(95, 35465388196),(63, 1516322070466)],[127,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨16,441837433149,0,3751316903830,[(63, 40572003705184)],[191,255,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,225219994511,0,2026979950599,[(191, 1732939509104),(127, 46368004234496)],[255,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨18,6014883685600,0,48321022520082,[(5, 675659983533)],[261,263,269,271,279,287,319,343,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,6009817201572,0,48300756583970,[(261, 20265936112),(7, 900879978044)],[263,271,279,287,319,343,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨20,6009817201572,0,48300756583970,[(261, 20265936112),(13, 900879978044)],[269,271,287,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,6004750717544,0,48275424163830,[(269, 25332420140),(263, 25332420140),(15, 1126099972555)],[271,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,6022750936006,0,48383425474602,[(263, -64668672170),(23, 1126099972555)],[279,287,319,343,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,6017684451978,0,48353026570434,[(279, 30398904168),(271, -77602406604),(31, 1351319967066)],[287,319,351,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,6012617967950,0,48317561182238,[(287, 35465388196),(63, 1576539961577)],[319,383,447,511]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨25,5806133497368,0,52240002024228,[(279, 1299704631828),(87, 1351319967066)],[343,351,383,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,5801067013340,0,52204536636032,[(343, 35465388196),(287, 1516322070466),(95, 1576539961577)],[351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,5796000529312,0,52164004763808,[(351, 40531872224),(319, 1732939509104),(127, 1801759956088)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨28,216617438638,0,1949556947742,[(319, 46368004234496),(191, 1801759956088)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨29,0,0,0,[(447, 1949556947742),(383, 52164004763808),(255, 2026979950599)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,261,263,269,271,279,287,319,343,351,383,447]⟩
def initial : Sparse.Cells := [(29, 217, 1066915124428552),(28, 55, -41840752471599),(27, 126, -5596398068453205),(26, 57, -2543253546014204),(25, 10, -446940064685654),(24, 44, -2026315234534283),(23, 33, -1522998427392966),(22, 7, -322087606217016),(21, 15, -692660604568812),(20, 3, -137424584230595),(19, 4, -183953619073799),(18, 1, -45578117385049),(17, 36, -47707565233826),(16, 11, -75537063772108),(15, 25, -1150432941924262),(14, 14, -645779895605000),(13, 3, -138004350792632),(12, 11, -521829104529132),(11, 11, -522163492474980),(10, 3, -141253612372202),(9, 8, -380468527985838),(8, 2, -93668492737746),(7, 3, -131567712320994),(6, 1, -43871103559082),(5, 3, -141098407558994),(4, 1, -46253777368582),(3, 2, -87742207118164),(2, 1, -43881236527138),(1, 1, -43881236527138),(0, 1, -43886303011166)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,6,[1,2,4]⟩,⟨255,0,[]⟩,⟨261,0,[]⟩,⟨263,0,[]⟩,⟨269,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨343,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R01334

namespace NOTTKernel.R01334
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01334

namespace NOTTKernel.R01334
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01334

namespace NOTTKernel.R01334
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01334

namespace NOTTKernel.R01334
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01334

namespace NOTTKernel.R01334
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R01334

namespace NOTTKernel.R01334
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,23,63,5],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01334
