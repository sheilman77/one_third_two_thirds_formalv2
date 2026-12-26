import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07248
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,47,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10048548211425,[],[[166683525497500000,4,6,7],[41665823725120000,7,7,8],[41665823725120000000,25,8,100,943],[53942457140000000,1,0],[53942457140000000,1,1],[53942457140000000,1,2],[53942457140000000,1,3],[53942457140000000,1,4],[53942457140000000,1,5],[53942457140000000,1,6],[53942457140000000,1,7],[53942457140000000,1,8]]⟩
def wire : List Int := (([9,1,-35827511043056,32,0,0,0,4215130583936,0,0,1,1,1,4209736338222,0,1,0,5394245714,2,1,1,5245340386910,0,1,0,-1030209802974,3,2,1,5239946141196,0,2,2,10788491428,1,-2060419605948,5,2,1,4204342092508,0,1,1,10788491428,7,3,1,5234551895482] ++ ([0,2,5,-3090629408922,3,16182737142,11,3,1,5234551895482,0,1,3,16182737142,15,4,1,5229157649768,0,2,11,21576982856,7,21576982856,21,3,1,4198947846794,0,1,5,16182737142,23,4,1,5229157649768,0,2,21,-4120839211896,7,21576982856,31,5,1,5345109010617,0,2] ++ [23,-579756804245,15,-579756804245,47,5,1,5345109010617,0,1,15,-579756804245,63,6,1,5461060371466,0,2,47,-695708165094,31,-695708165094,95,6,1,3551533903366,0,1,31,10761450643506,127,7,1,3667485264215,0,2,95,-811659525943,63,12555025750757,175,6,1,1683017992116,0,1,47,21972546111006])) ++ (([191,7,1,1798969352965,0,2,175,-811659525943,63,25634637129507,255,8,1,5394245714,0,2,191,14348600858008,127,29296728148008,258,2,1,5239946141196,0,1,2,10788491428,259,3,1,5234551895482,0,2,258,16182737142,3,16182737142,263,4,1,5229157649768,0,2,259,21576982856,7,21576982856] ++ [267,4,1,5229157649768,0,2,259,21576982856,11,21576982856,271,5,1,5223763404054,0,3,267,26971228570,263,26971228570,15,26971228570,279,5,1,5223763404054,0,2,263,26971228570,23,26971228570,287,6,1,5339714764903,0,3,279,-695708165094,271,-695708165094,31,32365474284,303,6,1,5339714764903]) ++ ([0,2,271,-695708165094,47,32365474284,319,7,1,5455666125752,0,3,303,-811659525943,287,-811659525943,63,37759719998,351,7,1,3546139657652,0,2,287,12555025750757,95,37759719998,383,8,1,3662091018501,0,3,351,-927610886792,319,14348600858008,127,43153965712,431,7,1,1677623746402,0,2,303,25634637129507] ++ [175,37759719998,447,8,1,1793575107251,0,3,431,-927610886792,319,29296728148008,191,43153965712,511,9,1,0,0,3,447,16142175965259,383,32958819166509,255,48548211426])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,258,259,263,267,271,279,287,303,319,351,383,431,447,511],32,511,-35827511043056,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4215130583936,0,31925409161328,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,258,259,263,267,271,279,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend [⟨1,4209736338222,0,31920014915614,[(0, 5394245714)],[1,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,259,263,267,271,279,287,303,319,351,383,431,447,511]⟩] [⟨2,5245340386910,0,35026827061678,[(0, -1030209802974)],[2,3,7,11,15,23,31,47,63,95,127,175,191,255,258,259,263,267,271,279,287,303,319,351,383,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5239946141196,0,35016038570250,[(2, 10788491428),(1, -2060419605948)],[3,7,11,15,23,31,47,63,95,127,175,191,255,259,263,267,271,279,287,303,319,351,383,431,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,4204342092508,0,31909226424186,[(1, 10788491428)],[5,7,15,21,23,31,47,63,95,127,175,191,255,263,271,279,287,303,319,351,383,431,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,5234551895482,0,34999855833108,[(5, -3090629408922),(3, 16182737142)],[7,15,23,31,47,63,95,127,175,191,255,263,271,279,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,5234551895482,0,34999855833108,[(3, 16182737142)],[11,15,31,47,63,95,127,175,191,255,267,271,287,303,319,351,383,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,5229157649768,0,34978278850252,[(11, 21576982856),(7, 21576982856)],[15,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,4198947846794,0,34594471460856,[(5, 16182737142)],[21,23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,5229157649768,0,38715310672752,[(21, -4120839211896),(7, 21576982856)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,5345109010617,0,39295067476997,[(23, -579756804245),(15, -579756804245)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,5345109010617,0,35558035654497,[(15, -579756804245)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,5461060371466,0,40031786198941,[(47, -695708165094),(31, -695708165094)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨13,3551533903366,0,28533616833491,[(31, 10761450643506)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,3667485264215,0,29345276359434,[(95, -811659525943),(63, 12555025750757)],[127,255,383,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨15,1683017992116,0,13585489543491,[(47, 21972546111006)],[175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,1798969352965,0,14397149069434,[(175, -811659525943),(63, 25634637129507)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨17,5394245714,0,48548211426,[(191, 14348600858008),(127, 29296728148008)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨18,5239946141196,0,40218224991448,[(2, 10788491428)],[258,259,263,267,271,279,287,303,319,351,383,431,447,511]⟩]) (HAppend.hAppend [⟨19,5234551895482,0,40202042254306,[(258, 16182737142),(3, 16182737142)],[259,263,267,271,279,287,303,319,351,383,431,447,511]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,5229157649768,0,40180465271450,[(259, 21576982856),(7, 21576982856)],[263,271,279,287,303,319,351,383,431,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨21,5229157649768,0,40180465271450,[(259, 21576982856),(11, 21576982856)],[267,271,287,303,319,351,383,431,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,5223763404054,0,40153494042880,[(267, 26971228570),(263, 26971228570),(15, 26971228570)],[271,287,303,319,351,383,431,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨23,5223763404054,0,43890525865380,[(263, 26971228570),(23, 26971228570)],[279,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,5339714764903,0,44586234030474,[(279, -695708165094),(271, -695708165094),(31, 32365474284)],[287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,5339714764903,0,40849202207974,[(271, -695708165094),(47, 32365474284)],[303,319,383,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,5455666125752,0,45438904113267,[(303, -811659525943),(287, -811659525943),(63, 37759719998)],[319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,3546139657652,0,32031208279717,[(287, 12555025750757),(95, 37759719998)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,3662091018501,0,32958819166509,[(351, -927610886792),(319, 14348600858008),(127, 43153965712)],[383,511]⟩]) (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨29,1677623746402,0,15214565078467,[(303, 25634637129507),(175, 37759719998)],[431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,1793575107251,0,16142175965259,[(431, -927610886792),(319, 29296728148008),(191, 43153965712)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨31,0,0,0,[(447, 16142175965259),(383, 32958819166509),(255, 48548211426)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,258,259,263,267,271,279,287,303,319,351,383,431,447]⟩
def initial : Sparse.Cells := [(31, 294, 1539590428401280),(30, 115, -1325482421434985),(29, 26, -343635984156835),(28, 137, -3551820398774373),(27, 44, -1151940456879543),(26, 70, -2735238356143228),(25, 21, -800927829642505),(24, 35, -1341702845991053),(23, 10, -378178054547220),(22, 16, -598871262983424),(21, 5, -186117071270396),(20, 6, -224997452002376),(19, 3, -111527852901068),(18, 1, -36846932354602),(17, 42, 43145761914228),(16, 19, -274081093787418),(15, 5, -81224332833967),(14, 23, -629221308004690),(13, 9, -250003349644967),(12, 14, -547683383136834),(11, 5, -191087063388997),(10, 9, -346856405436521),(9, 4, -153450314830544),(8, 1, -35795145568772),(7, 5, -188188279367772),(6, 2, -74697103283608),(5, 3, -113599060998444),(4, 1, -35811328305914),(3, 2, -74729468757892),(2, 1, -36857720846030),(1, 1, -35822116797342),(0, 1, -35827511043056)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨175,1,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨258,0,[]⟩,⟨259,0,[]⟩,⟨263,0,[]⟩,⟨267,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07248

namespace NOTTKernel.R07248
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07248

namespace NOTTKernel.R07248
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07248

namespace NOTTKernel.R07248
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07248

namespace NOTTKernel.R07248
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07248

namespace NOTTKernel.R07248
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07248

namespace NOTTKernel.R07248
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,47,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07248
