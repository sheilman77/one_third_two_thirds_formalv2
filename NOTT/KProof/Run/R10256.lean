import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,15,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10035451431172,[],[[44425375926200000,7,5,6],[313042510795000,13,4,6,7],[24441989658500000,32,7,20000,171607,9245,3],[23777900517075000000,32,8,200,1849,9245,3],[39390479080000000,1,0],[39390479080000000,1,1],[39390479080000000,1,2],[39390479080000000,1,3],[39390479080000000,1,4],[39390479080000000,1,5],[39390479080000000,1,6],[39390479080000000,1,7],[39390479080000000,1,8]]⟩
def wire : List Int := (([9,7,-46478016478476,27,0,0,0,5279871327756,0,0,1,1,0,5275932279848,0,1,0,3939047908,2,1,0,5275932279848,0,1,0,3939047908,3,2,1,5271993231940,0,2,2,7878095816,1,7878095816,5,2,1,5271993231940,0,1,1,7878095816,7,3,1,5268054184032] ++ ([0,2,5,11817143724,3,11817143724,15,4,1,6368307854770,0,1,7,-4401014682952,23,4,1,4951072625329,0,1,7,1267926234812,31,5,1,6051326296067,0,2,23,-5501268353690,15,1584907793515,47,5,1,817638495597,0,1,15,27753346795865,63,6,1,500656936894,0,2,47,1901889352218] ++ [31,33304016155038,79,5,1,11119948910277,0,1,15,-23758205277535,95,6,1,10802967351574,0,2,79,1901889352218,31,-28509846333042,111,6,1,5569279551104,0,2,79,33304016155038,47,-28509846333042,127,7,1,5252297992401,0,3,111,2218870910921,95,38854685514211,63,-33261487388549,143,5,1,5875529013692,0,1])) ++ ([15,2463894205390,159,6,1,5558547454989,0,2,143,1901889352218,31,2956673046468,175,6,1,324859654519,0,2,143,33304016155038,47,2956673046468,191,7,1,7878095816,0,3,175,2218870910921,159,38854685514211,63,3449451887546,207,6,1,10627170069199,0,2,143,-28509846333042,79,2956673046468,223,7,1,10310188510496] ++ ([0,3,207,2218870910921,159,-33261487388549,95,3449451887546,239,7,1,5076500710026,0,3,207,38854685514211,175,-33261487388549,111,3449451887546,255,8,1,4759519151323,0,4,239,2535852469624,223,44405354873384,191,-38013128444056,127,3942230728624,351,7,1,6043448200251,0,1,95,33316634059261,383,8,1,492778841078,0,2] ++ [351,44405354873384,127,38076153210584,479,8,1,5550669359173,0,2,351,3942230728624,223,38076153210584,511,9,1,0,0,3,479,49956024232557,383,4435009569702,255,42835672361907])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,351,383,479,511],27,511,-46478016478476,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5279871327756,0,33374054275601,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,351,383,479,511]⟩] (HAppend.hAppend [⟨1,5275932279848,0,33370115227693,[(0, 3939047908)],[1,3,5,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,351,383,479,511]⟩] [⟨2,5275932279848,0,33370115227693,[(0, 3939047908)],[2,3,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,351,383,479,511]⟩])) (HAppend.hAppend [⟨3,5271993231940,0,33362237131877,[(2, 7878095816),(1, 7878095816)],[3,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5271993231940,0,33362237131877,[(1, 7878095816)],[5,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,351,383,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5268054184032,0,33350419988153,[(5, 11817143724),(3, 11817143724)],[7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,351,383,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,6368307854770,0,37751434671105,[(7, -4401014682952)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,4951072625329,0,36074743606745,[(7, 1267926234812)],[23,31,63,95,127,159,191,223,255,351,383,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,6051326296067,0,41576011960435,[(23, -5501268353690),(15, 1584907793515)],[31,63,95,127,159,191,223,255,351,383,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨9,817638495597,0,9998087875240,[(15, 27753346795865)],[47,63,111,127,175,191,239,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,500656936894,0,8271995805397,[(47, 1901889352218),(31, 33304016155038)],[63,127,191,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,11119948910277,0,78034049846245,[(15, -23758205277535)],[79,95,111,127,207,223,239,255,351,383,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,10802967351574,0,81365848294497,[(79, 1901889352218),(31, -28509846333042)],[95,127,223,255,351,383,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,5569279551104,0,44730033691207,[(79, 33304016155038),(47, -28509846333042)],[111,127,239,255,383,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,5252297992401,0,42511162780286,[(111, 2218870910921),(95, 38854685514211),(63, -33261487388549)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,5875529013692,0,40345430983810,[(15, 2463894205390)],[143,159,175,191,207,223,239,255,479,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,5558547454989,0,43677229432062,[(143, 1901889352218),(31, 2956673046468)],[159,191,223,255,479,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,324859654519,0,7041414828772,[(143, 33304016155038),(47, 2956673046468)],[175,191,239,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,7878095816,0,4822543917851,[(175, 2218870910921),(159, 38854685514211),(63, 3449451887546)],[191,255,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,10627170069199,0,84226210345742,[(143, -28509846333042),(79, 2956673046468)],[207,223,239,255,479,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,10310188510496,0,87241027235291,[(207, 2218870910921),(159, -33261487388549),(95, 3449451887546)],[223,255,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,5076500710026,0,45371524831531,[(207, 38854685514211),(175, -33261487388549),(111, 3449451887546)],[239,255,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,4759519151323,0,42835672361907,[(239, 2535852469624),(223, 44405354873384),(191, -38013128444056),(127, 3942230728624)],[255,511]⟩] (List.replicate 95 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,6043448200251,0,48840364443086,[(95, 33316634059261)],[351,383,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,492778841078,0,4435009569702,[(351, 44405354873384),(127, 38076153210584)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨25,5550669359173,0,49956024232557,[(351, 3942230728624),(223, 38076153210584)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,0,0,0,[(479, 49956024232557),(383, 4435009569702),(255, 42835672361907)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,351,383,479]⟩
def initial : Sparse.Cells := [(26, 156, 596998606066074),(25, 33, -1251253623194490),(24, 33, -143575599731685),(23, 9, -389219150033907),(22, 90, -3658286799053928),(21, 18, -775881972099288),(20, 24, -1811342226772215),(19, 6, -445674834320037),(18, 24, -296902595814255),(17, 6, -105698590635597),(16, 9, -421603441841421),(15, 3, -145174508005770),(14, 24, -1067832320612250),(13, 6, -278764447222902),(12, 9, -689068856567256),(11, 3, -223840806454545),(10, 9, -163651025418576),(9, 3, -69306150234345),(8, 6, -299874640171113),(7, 3, -135559367868648),(6, 3, -152566190621940),(5, 3, -139363146573084),(4, 1, -46466199334752),(3, 2, -92932398669504),(2, 1, -46474077430568),(1, 1, -46474077430568),(0, 1, -46478016478476)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,44,[]⟩,⟨5,44,[]⟩]
def batchB002 : List Choice := [⟨7,37,[]⟩,⟨15,30,[]⟩,⟨23,7,[]⟩,⟨31,6,[]⟩]
def batchB006 : List Choice := [⟨47,23,[]⟩,⟨63,4,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨143,6,[]⟩,⟨159,2,[]⟩,⟨175,4,[]⟩,⟨191,1,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB006))⟩
end NOTTKernel.R10256

namespace NOTTKernel.R10256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10256

namespace NOTTKernel.R10256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10256

namespace NOTTKernel.R10256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10256

namespace NOTTKernel.R10256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10256

namespace NOTTKernel.R10256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10256

namespace NOTTKernel.R10256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10256

namespace NOTTKernel.R10256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB006))
end NOTTKernel.R10256

namespace NOTTKernel.R10256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,15,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10256
