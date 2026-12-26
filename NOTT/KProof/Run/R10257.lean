import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10257
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,15,111],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10030197419875,[],[[33253453603230000,7,5,6],[2246636773914000000000,5,6,8],[1615249170970000,13,4,6,7],[5940546870700000,32,7,20000,171607,9245,3],[13469788786895000000,32,8,200,1849,9245,3],[33552688750000000,1,0],[33552688750000000,1,1],[33552688750000000,1,2],[33552688750000000,1,3],[33552688750000000,1,4],[33552688750000000,1,5],[33552688750000000,1,6],[33552688750000000,1,7],[33552688750000000,1,8]]⟩
def wire : List Int := (([9,7,-22805126668747,27,0,0,0,2842966114667,0,0,1,1,0,2839610845792,0,1,0,3355268875,2,1,0,2839610845792,0,1,0,3355268875,3,2,1,2836255576917,0,2,2,6710537750,1,6710537750,5,2,1,2836255576917,0,1,1,6710537750,7,3,1,2832900308042] ++ ([0,2,5,10065806625,3,10065806625,15,4,1,5902696402390,0,1,7,-12279184377392,23,4,1,1214295868197,0,1,7,6474417759380,31,5,1,4284091962545,0,2,23,-15348980471740,15,8093022199225,47,5,1,1747481183884,0,1,15,20776076092530,63,6,1,128876744039,0,2,47,9711626639070] ++ [31,24931291311036,79,5,1,6346662116980,0,1,15,-2219828572950,95,6,1,4728057677135,0,2,79,9711626639070,31,-2663794287540,111,6,1,2191446898474,0,2,79,24931291311036,47,-2663794287540,127,7,1,572842458629,0,3,111,11330231078915,95,29086506529542,63,-3107760002130,143,5,1,5780530196101,0,1])) ++ ([15,610831031445,159,6,1,4161925756256,0,2,143,9711626639070,31,732997237734,175,6,1,1625314977595,0,2,143,24931291311036,47,732997237734,191,7,1,6710537750,0,3,175,11330231078915,159,29086506529542,63,855163444023,207,6,1,6224495910691,0,2,143,-2663794287540,79,732997237734,223,7,1,4605891470846] ++ ([0,3,207,11330231078915,159,-3107760002130,95,855163444023,239,7,1,2069280692185,0,3,207,29086506529542,175,-3107760002130,111,855163444023,255,8,1,450676252340,0,4,239,12948835518760,223,33241721748048,191,-3551725716720,127,977329650312,367,7,1,1740770646134,0,1,111,3154733766380,383,8,1,122166206289,0,2] ++ [367,12948835518760,127,3605410018720,495,8,1,1618604439845,0,2,367,977329650312,239,3605410018720,511,9,1,0,0,3,495,14567439958605,383,1099495856601,255,4056086271060])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,367,383,495,511],27,511,-22805126668747,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2842966114667,0,17436384210289,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,367,383,495,511]⟩] (HAppend.hAppend [⟨1,2839610845792,0,17433028941414,[(0, 3355268875)],[1,3,5,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,367,383,495,511]⟩] [⟨2,2839610845792,0,17433028941414,[(0, 3355268875)],[2,3,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,367,383,495,511]⟩])) (HAppend.hAppend [⟨3,2836255576917,0,17426318403664,[(2, 6710537750),(1, 6710537750)],[3,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,367,383,495,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2836255576917,0,17426318403664,[(1, 6710537750)],[5,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,367,383,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2832900308042,0,17416252597039,[(5, 10065806625),(3, 10065806625)],[7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,367,383,495,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,5902696402390,0,31847226729963,[(7, -12279184377392)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,367,383,495,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,1214295868197,0,10941834837659,[(7, 6474417759380)],[23,31,63,95,127,159,191,223,255,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,4284091962545,0,26290815309399,[(23, -15348980471740),(15, 8093022199225)],[31,63,95,127,159,191,223,255,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨9,1747481183884,0,11071150637433,[(15, 20776076092530)],[47,63,111,127,175,191,239,255,367,383,495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,128876744039,0,1359523998363,[(47, 9711626639070),(31, 24931291311036)],[63,127,191,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,6346662116980,0,40966428265272,[(15, -2219828572950)],[79,95,111,127,207,223,239,255,367,383,495,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,4728057677135,0,33791412404863,[(79, 9711626639070),(31, -2663794287540)],[95,127,223,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,2191446898474,0,16035136954236,[(79, 24931291311036),(47, -2663794287540)],[111,127,239,255,367,383,495,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,572842458629,0,4704905875321,[(111, 11330231078915),(95, 29086506529542),(63, -3107760002130)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,5780530196101,0,36765882944291,[(15, 610831031445)],[143,159,175,191,207,223,239,255,495,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,4161925756256,0,29590867083882,[(143, 9711626639070),(31, 732997237734)],[159,191,223,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,1625314977595,0,11834591633255,[(143, 24931291311036),(47, 732997237734)],[175,191,239,255,495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,6710537750,0,504360554340,[(175, 11330231078915),(159, 29086506529542),(63, 855163444023)],[191,255,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,6224495910691,0,46091428319362,[(143, -2663794287540),(79, 732997237734)],[207,223,239,255,495,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,4605891470846,0,37297808019108,[(207, 11330231078915),(159, -3107760002130),(95, 855163444023)],[223,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,2069280692185,0,17004921789820,[(207, 29086506529542),(175, -3107760002130),(111, 855163444023)],[239,255,495,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,450676252340,0,4056086271060,[(239, 12948835518760),(223, 33241721748048),(191, -3551725716720),(127, 977329650312)],[255,511]⟩] (List.replicate 111 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,1740770646134,0,14048331375361,[(111, 3154733766380)],[367,383,495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,122166206289,0,1099495856601,[(367, 12948835518760),(127, 3605410018720)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 111 (default : Site)) [⟨25,1618604439845,0,14567439958605,[(367, 977329650312),(239, 3605410018720)],[495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,0,0,0,[(495, 14567439958605),(383, 1099495856601),(255, 4056086271060)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,367,383,495]⟩
def initial : Sparse.Cells := [(26, 144, 466831427970672),(25, 24, -215370415220856),(24, 30, -5512206628218),(23, 6, -68985440369826),(22, 90, -59937149280204),(21, 18, -217146333089862),(20, 24, -693607824616131),(19, 6, -221004460371267),(18, 24, -17528227451019),(17, 6, -69231489579099),(16, 9, -245719326865281),(15, 3, -103360045204332),(14, 24, -100749619820232),(13, 6, -87913842968106),(12, 9, -274592054830110),(11, 3, -111852024017517),(10, 9, -40033827242214),(9, 3, -42864310021077),(8, 6, -175892145004563),(7, 3, -48931731888351),(6, 3, -105192538298667),(5, 3, -68354985166491),(4, 1, -22795060862122),(3, 2, -45590121724244),(2, 1, -22801771399872),(1, 1, -22801771399872),(0, 1, -22805126668747)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,9,[]⟩,⟨5,9,[]⟩,⟨7,8,[]⟩,⟨15,0,[]⟩,⟨23,5,[]⟩,⟨31,4,[]⟩,⟨47,7,[]⟩,⟨63,5,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,1,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨495,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10257

namespace NOTTKernel.R10257
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10257

namespace NOTTKernel.R10257
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10257

namespace NOTTKernel.R10257
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10257

namespace NOTTKernel.R10257
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10257

namespace NOTTKernel.R10257
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10257

namespace NOTTKernel.R10257
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,15,111],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10257
