import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10731
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,31,31,31],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10015536052064,[],[[23786219386450000,7,5,6],[25826560630840000,7,6,7],[25193609991360000,7,7,8],[12596804995680000000,32,8,200,1849,9245,3],[17262280070000000,1,0],[17262280070000000,1,1],[17262280070000000,1,2],[17262280070000000,1,3],[17262280070000000,1,4],[17262280070000000,1,5],[17262280070000000,1,6],[17262280070000000,1,7],[17262280070000000,1,8]]⟩
def wire : List Int := (([9,7,-20898126855011,23,0,0,0,2534897051196,0,0,1,1,0,2533170823189,0,1,0,1726228007,2,1,0,2533170823189,0,1,0,1726228007,3,2,1,2531444595182,0,2,2,3452456014,1,3452456014,5,2,1,2531444595182,0,1,1,3452456014,7,3,1,2529718367175] ++ [0,2,5,5178684021,3,5178684021,15,4,1,2527992139168,0,1,7,6904912028,31,5,1,4385578734828,0,1,15,-9287932978300,63,6,1,1414024085326,0,1,31,17829327897012,95,6,1,3537899217903,0,1,31,5086077101550,127,7,1,566344568401,0,2,95,20800882546514,63,5933756618475]) ++ ([159,6,1,3820960394434,0,1,31,3387710042364,191,7,1,849405744932,0,2,159,20800882546514,63,3952328382758,223,7,1,2973280877509,0,2,159,5933756618475,95,3952328382758,255,8,1,1726228007,0,3,223,23772437196016,191,6781436135400,127,4516946723152,287,6,1,4383852506821,0,1,31,10357368042] ++ ([319,7,1,1412297857319,0,2,287,20800882546514,63,12083596049,351,7,1,3536172989896,0,2,287,5933756618475,95,12083596049,383,8,1,564618340394,0,3,351,23772437196016,319,6781436135400,127,13809824056,415,7,1,3819234166427,0,2,287,3952328382758,159,12083596049,447,8,1,847679516925,0,3] ++ [415,23772437196016,319,4516946723152,191,13809824056,479,8,1,2971554649502,0,3,415,6781436135400,351,4516946723152,223,13809824056,511,9,1,0,0,4,479,26743991845518,447,7629115652325,383,5081565063546,255,15536052063])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511],23,511,-20898126855011,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2534897051196,0,19024896592472,[],[0,1,2,3,5,7,15,31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] [⟨1,2533170823189,0,19023170364465,[(0, 1726228007)],[1,3,5,7,15,31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩]) (HAppend.hAppend [⟨2,2533170823189,0,19023170364465,[(0, 1726228007)],[2,3,7,15,31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend [⟨3,2531444595182,0,19019717908451,[(2, 3452456014),(1, 3452456014)],[3,7,15,31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2531444595182,0,19019717908451,[(1, 3452456014)],[5,7,15,31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,2529718367175,0,19014539224430,[(5, 5178684021),(3, 5178684021)],[7,15,31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,2527992139168,0,19007634312402,[(7, 6904912028)],[15,31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,4385578734828,0,28295567290702,[(15, -9287932978300)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨8,1414024085326,0,10466239393690,[(31, 17829327897012)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,3537899217903,0,25333365321729,[(31, 5086077101550)],[95,127,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,566344568401,0,4532482775215,[(95, 20800882546514),(63, 5933756618475)],[127,255,383,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨11,3820960394434,0,27597854733977,[(31, 3387710042364)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,849405744932,0,6796972187463,[(159, 20800882546514),(63, 3952328382758)],[191,255,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨13,2973280877509,0,23787973248079,[(159, 5933756618475),(95, 3952328382758)],[223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,1726228007,0,15536052063,[(223, 23772437196016),(191, 6781436135400),(127, 4516946723152)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,4383852506821,0,32663883745460,[(31, 10357368042)],[287,319,351,383,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨16,1412297857319,0,11863001198946,[(287, 20800882546514),(63, 12083596049)],[319,383,447,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,3536172989896,0,28854002259562,[(287, 5933756618475),(95, 12083596049)],[351,383,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,564618340394,0,5081565063546,[(351, 23772437196016),(319, 6781436135400),(127, 13809824056)],[383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,3819234166427,0,31401552848341,[(287, 3952328382758),(159, 12083596049)],[415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,847679516925,0,7629115652325,[(415, 23772437196016),(319, 4516946723152),(191, 13809824056)],[447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨21,2971554649502,0,26743991845518,[(415, 6781436135400),(351, 4516946723152),(223, 13809824056)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,0,0,0,[(479, 26743991845518),(447, 7629115652325),(383, 5081565063546),(255, 15536052063)],[511]⟩]))))))).toArray,[3,5,7,15,31,63,95,127,159,191,223,255,287,319,351,383,415,447,479]⟩
def initial : Sparse.Cells := [(22, 72, 196059092973768),(21, 18, -364871321207262),(20, 18, -97263054502560),(19, 6, -158925347151807),(18, 18, -61597346259654),(17, 6, -147885961267098),(16, 6, -65054831096595),(15, 3, -90475320555597),(14, 18, 9327059901108),(13, 6, -125933168884005),(12, 6, -43102038713502),(11, 3, -80343262532631),(10, 6, -32062652828793),(9, 3, -75248161355073),(8, 3, -37018408968687),(7, 3, -90506392659723),(6, 3, -62642593724823),(5, 3, -62663308460907),(4, 1, -20892948170990),(3, 2, -41785896341980),(2, 1, -20896400627004),(1, 1, -20896400627004),(0, 1, -20898126855011)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,2,[]⟩,⟨95,0,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10731

namespace NOTTKernel.R10731
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10731

namespace NOTTKernel.R10731
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10731

namespace NOTTKernel.R10731
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10731

namespace NOTTKernel.R10731
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10731

namespace NOTTKernel.R10731
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10731

namespace NOTTKernel.R10731
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,31,31,31],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10731
