import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01688
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,11,143],5)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10019184347746,[],[[149912704188600000,4,5,6],[367190301649100000,4,6,7],[713475898422000000000,5,3,7],[29605587122630000000,1,8],[1157066925132000000000,5,7,8],[21315941940000000,1,0],[21315941940000000,1,1],[21315941940000000,1,2],[21315941940000000,1,3],[21315941940000000,1,4],[21315941940000000,1,5],[21315941940000000,1,6],[21315941940000000,1,7]]⟩
def wire : List Int := (([9,5,-28760303815176,33,0,0,0,2977611465812,0,0,1,1,0,3688955770040,0,1,0,-711344304228,2,1,0,2975479871618,0,1,0,2131594194,3,2,0,3686824175846,0,2,2,-1422688608456,1,4263188388,5,2,1,3686824175846,0,1,1,4263188388,7,3,1,3793829030302] ++ ([0,2,5,-321014563368,3,-321014563368,9,2,1,2259872379002,0,1,1,2858166782076,11,3,1,3682122249541,0,2,9,-4266749611617,3,14105778915,13,3,1,2257740784808,0,2,9,6394782582,5,4287250173114,15,4,1,3789127103997,0,3,13,-6125545276756,11,-428019417824,7,18807705220,23,4] ++ [1,4168148424358,0,1,7,-1497277576224,31,5,1,4163446498053,0,2,23,23509631525,15,-1871596970280,39,4,1,2183433945573,0,1,7,6441580338916,47,5,1,2178732019268,0,2,39,23509631525,15,8051975423645,55,5,1,2557753339629,0,2,39,-1871596970280,23,8051975423645,63,6,1,2553051413324])) ++ (([0,3,55,28211557830,47,-2245916364336,31,9662370508374,87,5,1,1616789867310,0,1,23,12756792785240,95,6,1,1612087941005,0,2,87,28211557830,31,15308151342288,119,6,1,6394782581,0,2,87,9662370508374,55,15308151342288,127,7,1,1692856276,0,3,119,32913484135,95,11272765593103,63,17859509899336] ++ [139,4,1,5483921180396,0,1,11,-7207195723420,143,5,1,5590926034852,0,2,139,-535024272280,15,-9008994654275,159,6,1,5965245428908,0,2,143,-2245916364336,31,-10810793585130,175,6,1,3980530950123,0,2,143,9662370508374,47,-10810793585130,191,7,1,4354850344179,0,3,175,-2620235758392,159,11272765593103]) ++ ([63,-12612592515985,223,7,1,3413886871860,0,2,159,17859509899336,95,-12612592515985,255,8,1,1803491787131,0,3,223,12883160677832,191,20410868456384,127,-14414391446840,399,6,1,3787434247721,0,1,143,10820950722786,415,7,1,4161753641777,0,2,399,-2620235758392,159,12624442509917,431,7,1,2177039162992,0,2] ++ [399,11272765593103,175,12624442509917,447,8,1,2551358557048,0,3,431,-2994555152448,415,12883160677832,191,14427934297048,479,8,1,1610395084729,0,2,415,20410868456384,223,14427934297048,511,9,1,0,0,3,479,14493555762561,447,22962227013432,255,16231426084179])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,399,415,431,447,479,511],33,511,-28760303815176,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2977611465812,0,19986511254768,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (HAppend.hAppend [⟨1,3688955770040,0,21411331457418,[(0, -711344304228)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,399,415,431,447,479,511]⟩] [⟨2,2975479871618,0,19984379660574,[(0, 2131594194)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,399,415,431,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3686824175846,0,21407068269030,[(2, -1422688608456),(1, 4263188388)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3686824175846,0,21407068269030,[(1, 4263188388)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,3793829030302,0,21728082832398,[(5, -321014563368),(3, -321014563368)],[7,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,2259872379002,0,19363453101810,[(1, 2858166782076)],[9,11,13,15,31,47,63,95,127,139,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,3682122249541,0,25054584178160,[(9, -4266749611617),(3, 14105778915)],[11,15,31,47,63,95,127,139,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,2257740784808,0,19357058319228,[(9, 6394782582),(5, 4287250173114)],[13,15,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,3789127103997,0,25482603595984,[(13, -6125545276756),(11, -428019417824),(7, 18807705220)],[15,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,4168148424358,0,24269111415088,[(7, -1497277576224)],[23,31,55,63,87,95,119,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨11,4163446498053,0,28397951572730,[(23, 23509631525),(15, -1871596970280)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨12,2183433945573,0,15286502493482,[(7, 6441580338916)],[39,47,55,63,119,127,175,191,255,431,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,2178732019268,0,17430628172339,[(39, 23509631525),(15, 8051975423645)],[47,63,127,175,191,255,431,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,2557753339629,0,17158099463762,[(39, -1871596970280),(23, 8051975423645)],[55,63,119,127,191,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨15,2553051413324,0,19676544536675,[(55, 28211557830),(47, -2245916364336),(31, 9662370508374)],[63,127,191,255,447,511]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨16,1616789867310,0,11512318629848,[(23, 12756792785240)],[87,95,119,127,223,255,479,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,1612087941005,0,13089800230442,[(87, 28211557830),(31, 15308151342288)],[95,127,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨18,6394782581,0,1849948121474,[(87, 9662370508374),(55, 15308151342288)],[119,127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,1692856276,0,1817034637339,[(119, 32913484135),(95, 11272765593103),(63, 17859509899336)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨20,5483921180396,0,41526363904593,[(11, -7207195723420)],[139,143,159,175,191,223,255,399,415,431,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,5590926034852,0,42061388176873,[(139, -535024272280),(15, -9008994654275)],[143,159,175,191,223,255,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,5965245428908,0,46780999958945,[(143, -2245916364336),(31, -10810793585130)],[159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,3980530950123,0,32592114370901,[(143, 9662370508374),(47, -10810793585130)],[175,191,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,4354850344179,0,36642294540563,[(175, -2620235758392),(159, 11272765593103),(63, -12612592515985)],[191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,3413886871860,0,28921490059609,[(159, 17859509899336),(95, -12612592515985)],[223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,1803491787131,0,16231426084179,[(223, 12883160677832),(191, 20410868456384),(127, -14414391446840)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 143 (default : Site)) [⟨27,3787434247721,0,31240437454087,[(143, 10820950722786)],[399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,4161753641777,0,34904424218945,[(399, -2620235758392),(159, 12624442509917)],[415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,2177039162992,0,19967671860984,[(399, 11272765593103),(175, 12624442509917)],[431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,2551358557048,0,22962227013432,[(431, -2994555152448),(415, 12883160677832),(191, 14427934297048)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,1610395084729,0,14493555762561,[(415, 20410868456384),(223, 14427934297048)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨32,0,0,0,[(479, 14493555762561),(447, 22962227013432),(255, 16231426084179)],[511]⟩]))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,399,415,431,447,479]⟩
def initial : Sparse.Cells := [(32, 366, 731217646154382),(31, 69, -758714860336640),(30, 138, -2698646432459412),(29, 33, -607264064589537),(28, 33, -994283387952612),(27, 11, -312613310959338),(26, 159, -2561060483904352),(25, 36, -957395766138428),(24, 72, -2462234231642391),(23, 22, -696388910372506),(22, 22, -930585218869136),(21, 11, -431643768909984),(20, 3, -112121852321829),(19, 51, -339672835596293),(18, 9, -82247414290653),(17, 14, -243143469830894),(16, 3, -56300128754526),(15, 28, -672463168316811),(14, 6, -146783305114977),(13, 11, -252112487618206),(12, 3, -70753933364826),(11, 11, -355317640515026),(10, 3, -94570507110246),(9, 8, -245844886537115),(8, 2, -51787221312648),(7, 3, -90500265151569),(6, 1, -26613481337328),(5, 3, -90078674381574),(4, 1, -29467384931016),(3, 2, -59648245760454),(2, 1, -28758172220982),(1, 1, -29471648119404),(0, 1, -28760303815176)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,59,[]⟩]
def batchB001 : List Choice := [⟨7,48,[]⟩,⟨9,9,[]⟩,⟨11,7,[]⟩,⟨13,7,[]⟩,⟨15,6,[]⟩]
def batchB006 : List Choice := [⟨23,28,[]⟩,⟨31,4,[]⟩,⟨39,25,[]⟩,⟨47,3,[]⟩,⟨55,12,[]⟩,⟨63,2,[]⟩,⟨87,14,[]⟩]
def batchB013 : List Choice := [⟨95,4,[]⟩,⟨119,5,[]⟩,⟨127,1,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨399,0,[]⟩,⟨415,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB006 batchB013))⟩
end NOTTKernel.R01688

namespace NOTTKernel.R01688
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01688

namespace NOTTKernel.R01688
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01688

namespace NOTTKernel.R01688
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01688

namespace NOTTKernel.R01688
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01688

namespace NOTTKernel.R01688
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01688

namespace NOTTKernel.R01688
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01688

namespace NOTTKernel.R01688
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01688

namespace NOTTKernel.R01688
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB006 passB013))
end NOTTKernel.R01688

namespace NOTTKernel.R01688
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,11,143],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01688
