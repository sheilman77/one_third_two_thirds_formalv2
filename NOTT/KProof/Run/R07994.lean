import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07994
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,31,63,5],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10055289184497,[],[[21179698183700000,3,6,7,6],[47713828382250000,7,7,8],[50168201799370000000,25,8,100,943],[61432427220000000,1,0],[61432427220000000,1,1],[61432427220000000,1,2],[61432427220000000,1,3],[61432427220000000,1,4],[61432427220000000,1,5],[61432427220000000,1,6],[61432427220000000,1,7],[61432427220000000,1,8]]⟩
def wire : List Int := (([9,1,-42995500644928,22,0,0,0,5072109364433,0,0,1,1,1,5065966121711,0,1,0,6143242722,2,1,1,5065966121711,0,1,0,6143242722,3,2,1,5059822878989,0,2,2,12286485444,1,12286485444,5,2,1,6245750083430,0,1,1,-2359567923438,7,3,1,6239606840708] ++ [0,2,5,18429728166,3,-3539351885157,15,4,1,6233463597986,0,1,7,24572970888,31,5,1,6247017474575,0,1,15,-67769382945,63,6,1,6240874231853,0,1,31,36859456332,95,6,1,6009380130706,0,1,31,1425824063214,127,7,1,6003236887984,0,2,95,43002699054,63,1663461407083]) ++ ([191,7,1,489217928303,0,1,63,40261594124850,255,8,1,251580584434,0,2,191,1901098750952,127,46013250428400,261,3,1,5994169498996,0,1,5,754741753302,263,4,1,5988026256274,0,2,261,24572970888,7,1006322337736,271,5,1,5981883013552,0,2,263,30716213610,15,1257902922170,287,6] ++ ([1,5995436890141,0,2,271,-81323259534,31,1509483506604,319,7,1,5989293647419,0,2,287,43002699054,63,1761064091038,351,7,1,5757799546272,0,2,287,1663461407083,95,1761064091038,383,8,1,5751656303550,0,3,351,49145941776,319,1901098750952,127,2012644675472,447,8,1,237637343869,0,2,319,46013250428400] ++ [191,2012644675472,511,9,1,0,0,3,447,2138736094821,383,51764906731950,255,2264225259906])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,95,127,191,255,261,263,271,287,319,351,383,447,511],22,511,-42995500644928,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5072109364433,0,40885715782427,[],[0,1,2,3,5,7,15,31,63,95,127,191,255,261,263,271,287,319,351,383,447,511]⟩] [⟨1,5065966121711,0,40879572539705,[(0, 6143242722)],[1,3,5,7,15,31,63,95,127,191,255,261,263,271,287,319,351,383,447,511]⟩]) (HAppend.hAppend [⟨2,5065966121711,0,40879572539705,[(0, 6143242722)],[2,3,7,15,31,63,95,127,191,255,263,271,287,319,351,383,447,511]⟩] (HAppend.hAppend [⟨3,5059822878989,0,40867286054261,[(2, 12286485444),(1, 12286485444)],[3,7,15,31,63,95,127,191,255,263,271,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,6245750083430,0,44425067667584,[(1, -2359567923438)],[5,7,15,31,63,95,127,191,255,261,263,271,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,6239606840708,0,44406637939418,[(5, 18429728166),(3, -3539351885157)],[7,15,31,63,95,127,191,255,263,271,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,6233463597986,0,44382064968530,[(7, 24572970888)],[15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,6247017474575,0,44449834351475,[(15, -67769382945)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨8,6240874231853,0,44412974895143,[(31, 36859456332)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,6009380130706,0,48320478387360,[(31, 1425824063214)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨10,6003236887984,0,48277475688306,[(95, 43002699054),(63, 1663461407083)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨11,489217928303,0,4151380770293,[(63, 40261594124850)],[191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨12,251580584434,0,2264225259906,[(191, 1901098750952),(127, 46013250428400)],[255,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨13,5994169498996,0,48168955147239,[(5, 754741753302)],[261,263,271,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,5988026256274,0,48144382176351,[(261, 24572970888),(7, 1006322337736)],[263,271,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,5981883013552,0,48113665962741,[(263, 30716213610),(15, 1257902922170)],[271,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,5995436890141,0,48194989222275,[(271, -81323259534),(31, 1509483506604)],[287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,5989293647419,0,48151986523221,[(287, 43002699054),(63, 1761064091038)],[319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨18,5757799546272,0,51814052673726,[(287, 1663461407083),(95, 1761064091038)],[351,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,5751656303550,0,51764906731950,[(351, 49145941776),(319, 1901098750952),(127, 2012644675472)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨20,237637343869,0,2138736094821,[(319, 46013250428400),(191, 2012644675472)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,0,0,0,[(447, 2138736094821),(383, 51764906731950),(255, 2264225259906)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,31,63,95,127,191,255,261,263,271,287,319,351,383,447]⟩
def initial : Sparse.Cells := [(21, 57, 340186636283520),(20, 16, 5102710905161),(19, 32, -1372697706031721),(18, 13, -561138428095578),(17, 13, -581509908996514),(16, 10, -448840776191677),(15, 7, -314307033457264),(14, 4, -179913984789562),(13, 1, -44594183572342),(12, 9, -3293188868610),(11, 3, -17597569693941),(10, 6, -267478417997925),(9, 3, -134215458247845),(8, 3, -138382352068491),(7, 3, -138492930437487),(6, 3, -138289622288652),(5, 3, -138363341201316),(4, 1, -45348925325644),(3, 2, -85954141833524),(2, 1, -42989357402206),(1, 1, -42989357402206),(0, 1, -42995500644928)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨261,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07994

namespace NOTTKernel.R07994
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07994

namespace NOTTKernel.R07994
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07994

namespace NOTTKernel.R07994
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07994

namespace NOTTKernel.R07994
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07994

namespace NOTTKernel.R07994
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07994

namespace NOTTKernel.R07994
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,31,63,5],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07994
