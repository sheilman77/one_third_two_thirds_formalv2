import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07728
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,31,23],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10012194073846,[],[[15525825492440000,7,5,6],[237972631901100000,4,6,7],[27949482830230000,7,7,8],[163637142436100000000,26,8,20,177],[13548970940000000,1,0],[13548970940000000,1,1],[13548970940000000,1,2],[13548970940000000,1,3],[13548970940000000,1,4],[13548970940000000,1,5],[13548970940000000,1,6],[13548970940000000,1,7],[13548970940000000,1,8]]⟩
def wire : List Int := (([9,1,-26667473068630,28,0,0,0,3284936922565,0,0,1,1,1,3283582025471,0,1,0,1354897094,2,1,1,3283582025471,0,1,0,1354897094,3,2,1,3282227128377,0,2,2,2709794188,1,2709794188,5,2,1,3282227128377,0,1,1,2709794188,7,3,1,3280872231283] ++ ([0,2,5,4064691282,3,4064691282,15,4,1,3838655802828,0,1,7,-2231134286180,23,4,1,3974201729935,0,1,7,-2773317994608,31,5,1,4705229377505,0,2,23,-3655138237850,15,-4332867873385,47,5,1,1898823963876,0,1,15,9699159194760,63,6,1,2765397538553,0,2,47,-5199441448062] ++ [31,11638991033712,79,5,1,2836913059943,0,1,15,5008713714425,95,6,1,3703486634620,0,2,79,-5199441448062,31,6010456457310,111,6,1,897081220991,0,2,79,11638991033712,47,6010456457310,127,7,1,1763654795668,0,3,111,-6066015022739,95,13578822872664,63,7012199200195,159,6,1,3420724044630,0,1])) ++ ([31,7707031997250,191,7,1,1480892205678,0,2,159,13578822872664,63,8991537330125,223,7,1,2418981301745,0,2,159,7012199200195,95,8991537330125,255,8,1,479149462793,0,3,223,15518654711616,191,8013941943080,127,10276042663000,279,5,1,3495052267142,0,1,23,2395747313965,287,6,1,4226079914712,0,2] ++ ([279,-4386165885420,31,2874896776758,319,7,1,2286248075760,0,2,287,13578822872664,63,3354046239551,351,7,1,3224337171827,0,2,287,7012199200195,95,3354046239551,383,8,1,1284505332875,0,3,351,15518654711616,319,8013941943080,127,3833195702344,415,7,1,2941574581837,0,2,287,8991537330125,159,3354046239551,447,8] ++ [1,1001742742885,0,3,415,15518654711616,319,10276042663000,191,3833195702344,479,8,1,1939831838952,0,3,415,8013941943080,351,10276042663000,223,3833195702344,511,9,1,0,0,4,479,17458486550568,447,9015684685965,383,11560547995875,255,4312345165137])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,279,287,319,351,383,415,447,479,511],28,511,-26667473068630,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3284936922565,0,22008983553852,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,279,287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend [⟨1,3283582025471,0,22007628656758,[(0, 1354897094)],[1,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,279,287,319,351,383,415,447,479,511]⟩] [⟨2,3283582025471,0,22007628656758,[(0, 1354897094)],[2,3,7,15,23,31,47,63,79,95,111,127,159,191,223,255,279,287,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend [⟨3,3282227128377,0,22004918862570,[(2, 2709794188),(1, 2709794188)],[3,7,15,23,31,47,63,79,95,111,127,159,191,223,255,279,287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3282227128377,0,22004918862570,[(1, 2709794188)],[5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,279,287,319,351,383,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3280872231283,0,22000854171288,[(5, 4064691282),(3, 4064691282)],[7,15,23,31,47,63,79,95,111,127,159,191,223,255,279,287,319,351,383,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,3838655802828,0,24231988457468,[(7, -2231134286180)],[15,31,47,63,79,95,111,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,3974201729935,0,29301677234204,[(7, -2773317994608)],[23,31,63,95,127,159,191,223,255,279,287,319,351,383,415,447,479,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,4705229377505,0,32956815472054,[(23, -3655138237850),(15, -4332867873385)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,1898823963876,0,14532829262708,[(15, 9699159194760)],[47,63,111,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,2765397538553,0,21317824438342,[(47, -5199441448062),(31, 11638991033712)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,2836913059943,0,20161363839110,[(15, 5008713714425)],[79,95,111,127,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,3703486634620,0,28167210700801,[(79, -5199441448062),(31, 6010456457310)],[95,127,223,255,351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,897081220991,0,8522372805398,[(79, 11638991033712),(47, 6010456457310)],[111,127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,1763654795668,0,14588387828137,[(111, -6066015022739),(95, 13578822872664),(63, 7012199200195)],[127,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨15,3420724044630,0,25905109980881,[(31, 7707031997250)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨16,1480892205678,0,12326287108217,[(159, 13578822872664),(63, 8991537330125)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,2418981301745,0,19830999876753,[(159, 7012199200195),(95, 8991537330125)],[223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨18,479149462793,0,4312345165137,[(223, 15518654711616),(191, 8013941943080),(127, 10276042663000)],[255,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,3495052267142,0,28484384336209,[(23, 2395747313965)],[279,287,319,351,383,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,4226079914712,0,32870550221629,[(279, -4386165885420),(31, 2874896776758)],[287,319,351,383,415,447,479,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,2286248075760,0,19291727348965,[(287, 13578822872664),(63, 3354046239551)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,3224337171827,0,27079202707491,[(287, 7012199200195),(95, 3354046239551)],[351,383,479,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,1284505332875,0,11560547995875,[(351, 15518654711616),(319, 8013941943080),(127, 3833195702344)],[383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,2941574581837,0,24534339397581,[(287, 8991537330125),(159, 3354046239551)],[415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,1001742742885,0,9015684685965,[(415, 15518654711616),(319, 10276042663000),(191, 3833195702344)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,1939831838952,0,17458486550568,[(415, 8013941943080),(351, 10276042663000),(223, 3833195702344)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,0,0,0,[(479, 17458486550568),(447, 9015684685965),(383, 11560547995875),(255, 4312345165137)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,279,287,319,351,383,415,447,479]⟩
def initial : Sparse.Cells := [(27, 210, 273768025657158),(26, 48, -677500530573246),(25, 48, -370745396159337),(24, 15, -327596429288838),(23, 60, -622751100147915),(22, 18, -432771404096844),(21, 18, -325829247145206),(20, 9, -275953297388304),(19, 3, -81110743100127),(18, 54, -252494685485826),(17, 15, -279808529802924),(16, 15, -192566243868693),(15, 6, -152691245308965),(14, 24, -379733885546649),(13, 6, -76270906632855),(12, 9, -250114315666254),(11, 3, -71645292773463),(10, 9, -202271771766837),(9, 3, -57573956332458),(8, 6, -198933437292465),(7, 3, -88297985042022),(6, 3, -86671433916738),(5, 3, -79978031058198),(4, 1, -26663408377348),(3, 2, -53326816754696),(2, 1, -26666118171536),(1, 1, -26666118171536),(0, 1, -26667473068630)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,8,[]⟩,⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,6,[]⟩,⟨7,5,[]⟩,⟨15,4,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,4,[]⟩,⟨63,0,[]⟩,⟨79,2,[]⟩,⟨95,0,[]⟩,⟨111,3,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07728

namespace NOTTKernel.R07728
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07728

namespace NOTTKernel.R07728
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07728

namespace NOTTKernel.R07728
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07728

namespace NOTTKernel.R07728
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07728

namespace NOTTKernel.R07728
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07728

namespace NOTTKernel.R07728
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,31,23],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07728
