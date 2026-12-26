import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10532
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,7,31,31,7],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10032436354285,[],[[23862358495730000,7,6,7],[33452489068930000,7,7,8],[923266336641000,13,5,7,8],[6690497813786000000,32,8,500,4721,9442,3],[36040393650000000,1,0],[36040393650000000,1,1],[36040393650000000,1,2],[36040393650000000,1,3],[36040393650000000,1,4],[36040393650000000,1,5],[36040393650000000,1,6],[36040393650000000,1,7],[36040393650000000,1,8]]⟩
def wire : List Int := (([9,7,-27229171317961,29,0,0,0,3377685261176,0,0,1,1,0,3374081221811,0,1,0,3604039365,2,1,0,3374081221811,0,1,0,3604039365,3,2,1,3370477182446,0,2,2,7208078730,1,7208078730,5,2,1,3370477182446,0,1,1,7208078730,7,3,1,4198334758890] ++ ([0,2,5,-2483572729332,3,-2483572729332,15,4,1,4194730719525,0,1,7,14416157460,31,5,1,4784225600572,0,1,15,-2947474405235,39,4,1,3271464382884,0,1,7,3707481504024,47,5,1,3267860343519,0,2,39,18020196825,15,4634351880030,63,6,1,3857355224566,0,2,47,-3536969286282] ++ [31,5561222256036,95,6,1,1801286791223,0,1,31,17897632856094,127,7,1,874416415217,0,2,95,6488092632042,63,20880571665443,159,6,1,3913413224720,0,1,31,5224874255112,191,7,1,2986542848714,0,2,159,6488092632042,63,6095686630964,223,7,1,930474415371,0,2,159,20880571665443,95,6095686630964])) ++ ([255,8,1,3604039365,0,3,223,7414963008048,191,23863510474792,127,6966499006816,263,4,1,4194730719525,0,1,7,14416157460,271,5,1,4191126680160,0,2,263,18020196825,15,18020196825,287,6,1,4780621561207,0,2,271,-3536969286282,31,21624236190,295,5,1,3267860343519,0,2,263,4634351880030] ++ ([39,18020196825,303,6,1,3264256304154,0,3,295,21624236190,271,5561222256036,47,21624236190,319,7,1,3853751185201,0,3,303,-4126464167329,287,6488092632042,63,25228275555,351,7,1,1797682751858,0,2,287,20880571665443,95,25228275555,383,8,1,870812375852,0,3,351,7414963008048,319,23863510474792,127,28832314920] ++ [415,7,1,3909809185355,0,2,287,6095686630964,159,25228275555,447,8,1,2982938809349,0,3,415,7414963008048,319,6966499006816,191,28832314920,479,8,1,926870376006,0,3,415,23863510474792,351,6966499006816,223,28832314920,511,9,1,0,0,4,479,8341833384054,447,26846449284141,383,7837311382668,255,32436354285])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,39,47,63,95,127,159,191,223,255,263,271,287,295,303,319,351,383,415,447,479,511],29,511,-27229171317961,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3377685261176,0,25595278829874,[],[0,1,2,3,5,7,15,31,39,47,63,95,127,159,191,223,255,263,271,287,295,303,319,351,383,415,447,479,511]⟩] (HAppend.hAppend [⟨1,3374081221811,0,25591674790509,[(0, 3604039365)],[1,3,5,7,15,31,39,47,63,95,127,159,191,223,255,263,271,287,295,303,319,351,383,415,447,479,511]⟩] [⟨2,3374081221811,0,25591674790509,[(0, 3604039365)],[2,3,7,15,31,39,47,63,95,127,159,191,223,255,263,271,287,295,303,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend [⟨3,3370477182446,0,25584466711779,[(2, 7208078730),(1, 7208078730)],[3,7,15,31,39,47,63,95,127,159,191,223,255,263,271,287,295,303,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3370477182446,0,25584466711779,[(1, 7208078730)],[5,7,15,31,39,47,63,95,127,159,191,223,255,263,271,287,295,303,319,351,383,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4198334758890,0,28068039441111,[(5, -2483572729332),(3, -2483572729332)],[7,15,31,39,47,63,95,127,159,191,223,255,263,271,287,295,303,319,351,383,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,4194730719525,0,28437186444002,[(7, 14416157460)],[15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,4784225600572,0,31384660849237,[(15, -2947474405235)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,3271464382884,0,24360557937087,[(7, 3707481504024)],[39,47,63,127,191,255,295,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨9,3267860343519,0,24342537740262,[(39, 18020196825),(15, 4634351880030)],[47,63,127,191,255,303,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,3857355224566,0,27879507026544,[(47, -3536969286282),(31, 5561222256036)],[63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,1801286791223,0,13487027993143,[(31, 17897632856094)],[95,127,223,255,351,383,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨12,874416415217,0,6998935361101,[(95, 6488092632042),(63, 20880571665443)],[127,255,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,3913413224720,0,28327971027776,[(31, 5224874255112)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨14,2986542848714,0,23895946829077,[(159, 6488092632042),(63, 6095686630964)],[191,255,447,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,930474415371,0,7447399362333,[(159, 20880571665443),(95, 6095686630964)],[223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,3604039365,0,32436354285,[(223, 7414963008048),(191, 23863510474792),(127, 6966499006816)],[255,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,4194730719525,0,32230333806351,[(7, 14416157460)],[263,271,287,295,303,319,351,383,415,447,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,4191126680160,0,32595876769877,[(263, 18020196825),(15, 18020196825)],[271,287,303,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,4780621561207,0,36132846056159,[(271, -3536969286282),(31, 21624236190)],[287,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,3267860343519,0,27595981926321,[(263, 4634351880030),(39, 18020196825)],[295,303,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,3264256304154,0,27574357690131,[(295, 21624236190),(271, 5561222256036),(47, 21624236190)],[303,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,3853751185201,0,31700821857460,[(303, -4126464167329),(287, 6488092632042),(63, 25228275555)],[319,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,1797682751858,0,15252274390716,[(287, 20880571665443),(95, 25228275555)],[351,383,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨24,870812375852,0,7837311382668,[(351, 7414963008048),(319, 23863510474792),(127, 28832314920)],[383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,3909809185355,0,32205343858846,[(287, 6095686630964),(159, 25228275555)],[415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,2982938809349,0,26846449284141,[(415, 7414963008048),(319, 6966499006816),(191, 28832314920)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,926870376006,0,8341833384054,[(415, 23863510474792),(351, 6966499006816),(223, 28832314920)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,0,0,0,[(479, 8341833384054),(447, 26846449284141),(383, 7837311382668),(255, 32436354285)],[511]⟩]))))))).toArray,[3,5,7,15,31,39,47,63,95,127,159,191,223,255,263,271,287,295,303,319,351,383,415,447,479]⟩
def initial : Sparse.Cells := [(28, 180, 609763247448264),(27, 30, -153043036556448),(26, 60, -1266524623633290),(25, 12, -324372370249761),(24, 60, -316067728559640),(23, 12, -153290129136504),(22, 36, -1018834969473066),(21, 18, -450567713799324),(20, 6, -153088782360171),(19, 9, -297078886989519),(18, 6, -178016973449478),(17, 3, -89062547315214),(16, 30, 13144904038932),(15, 6, -45513644838999),(14, 12, -263436792031455),(13, 3, -82230347765583),(12, 12, -92354550918198),(11, 3, -44212071962637),(10, 9, -255531901840674),(9, 6, -153088782360171),(8, 3, -77983351275522),(7, 3, -97904970530919),(6, 3, -89062547315214),(5, 3, -89105795787594),(4, 1, -27218359199866),(3, 2, -54436718399732),(2, 1, -27225567278596),(1, 1, -27225567278596),(0, 1, -27229171317961)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨295,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10532

namespace NOTTKernel.R10532
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10532

namespace NOTTKernel.R10532
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10532

namespace NOTTKernel.R10532
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10532

namespace NOTTKernel.R10532
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10532

namespace NOTTKernel.R10532
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10532

namespace NOTTKernel.R10532
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,7,31,31,7],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10532
