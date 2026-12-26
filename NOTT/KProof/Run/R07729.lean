import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07729
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,31,31],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010123071669,[],[[18698054174500000,7,5,6],[241496691097200000,4,6,7],[26860890682100000,7,7,8],[151456930168400000000,26,8,20,177],[11247857410000000,1,0],[11247857410000000,1,1],[11247857410000000,1,2],[11247857410000000,1,3],[11247857410000000,1,4],[11247857410000000,1,5],[11247857410000000,1,6],[11247857410000000,1,7],[11247857410000000,1,8]]⟩
def wire : List Int := (([9,1,-24415282506058,27,0,0,0,3039261675035,0,0,1,1,1,3038136889294,0,1,0,1124785741,2,1,1,3038136889294,0,1,0,1124785741,3,2,1,3037012103553,0,2,2,2249571482,1,2249571482,5,2,1,3037012103553,0,1,1,2249571482,7,3,1,3035887317812] ++ ([0,2,5,3374357223,3,3374357223,15,4,1,3675312259697,0,1,7,-2557699767540,23,4,1,3034762532071,0,1,7,4499142964,31,5,1,4517624502979,0,2,23,-7414309854540,15,-4211561216410,47,5,1,1339641919999,0,1,15,11678351698490,63,6,1,2181954163281,0,2,47,-5053873459692] ++ [31,14014022038188,79,5,1,2953216389316,0,1,15,3610479351905,95,6,1,3795528632598,0,2,79,-5053873459692,31,4332575222286,111,6,1,617546049618,0,2,79,14014022038188,47,4332575222286,127,7,1,1459858292900,0,3,111,-5896185702974,95,16349692377886,63,5054671092667,159,6,1,3401940530978,0,1])) ++ ([31,6694103832006,191,7,1,1066270191280,0,2,159,16349692377886,63,7809787804007,223,7,1,2679844660597,0,2,159,5054671092667,95,7809787804007,255,8,1,344174320899,0,3,223,18685362717584,191,5776766963048,127,8925471776008,287,6,1,4173450182080,0,1,31,2065045925394,319,7,1,1837779842382,0,2] ++ ([287,16349692377886,63,2409220246293,351,7,1,3451354311699,0,2,287,5054671092667,95,2409220246293,383,8,1,1115683972001,0,3,351,18685362717584,319,5776766963048,127,2753394567192,415,7,1,3057766210079,0,2,287,7809787804007,159,2409220246293,447,8,1,722095870381,0,3,415,18685362717584,319,8925471776008,191,2753394567192] ++ [479,8,1,2335670339698,0,3,415,5776766963048,351,8925471776008,223,2753394567192,511,9,1,0,0,4,479,21021033057282,447,6498862833429,383,10041155748009,255,3097568888091])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,287,319,351,383,415,447,479,511],27,511,-24415282506058,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3039261675035,0,19586830828807,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend [⟨1,3038136889294,0,19585706043066,[(0, 1124785741)],[1,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] [⟨2,3038136889294,0,19585706043066,[(0, 1124785741)],[2,3,7,15,23,31,47,63,79,95,111,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend [⟨3,3037012103553,0,19583456471584,[(2, 2249571482),(1, 2249571482)],[3,7,15,23,31,47,63,79,95,111,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3037012103553,0,19583456471584,[(1, 2249571482)],[5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3035887317812,0,19580082114361,[(5, 3374357223),(3, 3374357223)],[7,15,23,31,47,63,79,95,111,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,3675312259697,0,22137781881901,[(7, -2557699767540)],[15,31,47,63,79,95,111,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,3034762532071,0,23283835838794,[(7, 4499142964)],[23,31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,4517624502979,0,30698145693334,[(23, -7414309854540),(15, -4211561216410)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨9,1339641919999,0,10459430183411,[(15, 11678351698490)],[47,63,111,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,2181954163281,0,16684123655146,[(47, -5053873459692),(31, 14014022038188)],[63,127,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,2953216389316,0,20140876999313,[(15, 3610479351905)],[79,95,111,127,223,255,351,383,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,3795528632598,0,28372733041985,[(79, -5053873459692),(31, 4332575222286)],[95,127,223,255,351,383,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,617546049618,0,6126854961125,[(79, 14014022038188),(47, 4332575222286)],[111,127,255,383,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,1459858292900,0,12023040664099,[(111, -5896185702974),(95, 16349692377886),(63, 5054671092667)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,3401940530978,0,25224028229025,[(31, 6694103832006)],[159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨16,1066270191280,0,8874335851139,[(159, 16349692377886),(63, 7809787804007)],[191,255,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,2679844660597,0,21782931605675,[(159, 5054671092667),(95, 7809787804007)],[223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,344174320899,0,3097568888091,[(223, 18685362717584),(191, 5776766963048),(127, 8925471776008)],[255,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨19,4173450182080,0,31774026987323,[(31, 2065045925394)],[287,319,351,383,415,447,479,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,1837779842382,0,15424334609437,[(287, 16349692377886),(63, 2409220246293)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,3451354311699,0,28726518465593,[(287, 5054671092667),(95, 2409220246293)],[351,383,479,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,1115683972001,0,10041155748009,[(351, 18685362717584),(319, 5776766963048),(127, 2753394567192)],[383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,3057766210079,0,25184225551013,[(287, 7809787804007),(159, 2409220246293)],[415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,722095870381,0,6498862833429,[(415, 18685362717584),(319, 8925471776008),(191, 2753394567192)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,2335670339698,0,21021033057282,[(415, 5776766963048),(351, 8925471776008),(223, 2753394567192)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,0,0,0,[(479, 21021033057282),(447, 6498862833429),(383, 10041155748009),(255, 3097568888091)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,287,319,351,383,415,447,479]⟩
def initial : Sparse.Cells := [(26, 192, 282914148578124),(25, 42, -688842200691822),(24, 42, -233814200344428),(23, 12, -264107888826300),(22, 54, -480322486037334),(21, 15, -372808983014598),(20, 15, -222746557368117),(19, 6, -176598142283886),(18, 54, -179433722107554),(17, 15, -296429527555500),(16, 15, -146367101909019),(15, 6, -148823794844214),(14, 24, -317780360476707),(13, 6, -60891116422305),(12, 9, -248221849503351),(11, 3, -70067262621741),(10, 9, -165929551568184),(9, 3, -45863645581986),(8, 6, -188988417836250),(7, 3, -73212103945944),(6, 3, -80898700677456),(5, 3, -73225601374836),(4, 1, -24411908148835),(3, 2, -48823816297670),(2, 1, -24414157720317),(1, 1, -24414157720317),(0, 1, -24415282506058)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,8,[]⟩,⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,6,[]⟩,⟨7,5,[]⟩,⟨15,4,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,8,[]⟩,⟨63,0,[]⟩,⟨79,2,[]⟩,⟨95,0,[]⟩,⟨111,3,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07729

namespace NOTTKernel.R07729
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07729

namespace NOTTKernel.R07729
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07729

namespace NOTTKernel.R07729
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07729

namespace NOTTKernel.R07729
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07729

namespace NOTTKernel.R07729
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07729

namespace NOTTKernel.R07729
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,31,31],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07729
