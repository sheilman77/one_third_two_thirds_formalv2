import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10611
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,15,47],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005853194306,[],[[87177521788900000,4,5,6],[29732233859440000,7,6,7],[303872974685200000,4,7,8],[15581358246570000000,32,8,200,1849,9245,3],[6503549230000000,1,0],[6503549230000000,1,1],[6503549230000000,1,2],[6503549230000000,1,3],[6503549230000000,1,4],[6503549230000000,1,5],[6503549230000000,1,6],[6503549230000000,1,7],[6503549230000000,1,8]]⟩
def wire : List Int := (([9,7,-25716510540600,24,0,0,0,3122124843616,0,0,1,1,0,3121474488693,0,1,0,650354923,2,1,0,3121474488693,0,1,0,650354923,3,2,1,3120824133770,0,2,2,1300709846,1,1300709846,5,2,1,3120824133770,0,1,1,1300709846,7,3,1,3120173778847] ++ [0,2,5,1951064769,3,1951064769,15,4,1,4143202857935,0,1,7,-4092116316352,31,5,1,4206017738875,0,1,15,-314074404700,47,5,1,3428531574832,0,1,15,3573356415515,63,6,1,3491346455772,0,2,47,-376889285640,31,4288027698618,95,6,1,1301459307459,0,1,31,17427350588496]) ++ ([127,7,1,586788024356,0,2,95,5002698981721,63,20331909019912,143,5,1,3855826616534,0,1,15,1436881207005,159,6,1,3918641497474,0,2,143,-376889285640,31,1724257448406,175,6,1,3141155333431,0,2,143,4288027698618,47,1724257448406,191,7,1,3203970214371,0,3,175,-439704166580,159,5002698981721] ++ ([63,2011633689807,223,7,1,1014083066058,0,2,159,20331909019912,95,2011633689807,255,8,1,299411782955,0,3,223,5717370264824,191,23236467451328,127,2299009931208,303,6,1,3129119791877,0,1,47,1796470697730,319,7,1,3191934672817,0,2,303,-439704166580,63,2095882480685,383,8,1,287376241401,0,2] ++ [319,23236467451328,127,2395294263640,431,7,1,2841743550476,0,2,303,2011633689807,175,2095882480685,447,8,1,2904558431416,0,3,431,-502519047520,319,2299009931208,191,2395294263640,511,9,1,0,0,3,447,26141025882744,383,2586386172609,255,2694706046595])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,143,159,175,191,223,255,303,319,383,431,447,511],24,511,-25716510540600,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3122124843616,0,23009441414952,[],[0,1,2,3,5,7,15,31,47,63,95,127,143,159,175,191,223,255,303,319,383,431,447,511]⟩] [⟨1,3121474488693,0,23008791060029,[(0, 650354923)],[1,3,5,7,15,31,47,63,95,127,143,159,175,191,223,255,303,319,383,431,447,511]⟩]) (HAppend.hAppend [⟨2,3121474488693,0,23008791060029,[(0, 650354923)],[2,3,7,15,31,47,63,95,127,143,159,175,191,223,255,303,319,383,431,447,511]⟩] (HAppend.hAppend [⟨3,3120824133770,0,23007490350183,[(2, 1300709846),(1, 1300709846)],[3,7,15,31,47,63,95,127,143,159,175,191,223,255,303,319,383,431,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3120824133770,0,23007490350183,[(1, 1300709846)],[5,7,15,31,47,63,95,127,143,159,175,191,223,255,303,319,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3120173778847,0,23005539285414,[(5, 1951064769),(3, 1951064769)],[7,15,31,47,63,95,127,143,159,175,191,223,255,303,319,383,431,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,4143202857935,0,27097655601766,[(7, -4092116316352)],[15,31,47,63,95,127,143,159,175,191,223,255,303,319,383,431,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,4206017738875,0,27411730006466,[(15, -314074404700)],[31,63,95,127,159,191,223,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨8,3428531574832,0,24936700170521,[(15, 3573356415515)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,3491346455772,0,25313589456161,[(47, -376889285640),(31, 4288027698618)],[63,127,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨10,1301459307459,0,9984379417970,[(31, 17427350588496)],[95,127,223,255,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨11,586788024356,0,4981680436249,[(95, 5002698981721),(63, 20331909019912)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,3855826616534,0,28367096045691,[(15, 1436881207005)],[143,159,175,191,223,255,431,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,3918641497474,0,28743985331331,[(143, -376889285640),(31, 1724257448406)],[159,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,3141155333431,0,25491469331343,[(143, 4288027698618),(47, 1724257448406)],[175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,3203970214371,0,25931173497923,[(175, -439704166580),(159, 5002698981721),(63, 2011633689807)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,1014083066058,0,8412076311419,[(159, 20331909019912),(95, 2011633689807)],[223,255,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,299411782955,0,2694706046595,[(223, 5717370264824),(191, 23236467451328),(127, 2299009931208)],[255,511]⟩] (List.replicate 47 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,3129119791877,0,25383149457357,[(47, 1796470697730)],[303,319,383,431,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,3191934672817,0,25822853623937,[(303, -439704166580),(63, 2095882480685)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨20,287376241401,0,2586386172609,[(319, 23236467451328),(127, 2395294263640)],[383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨21,2841743550476,0,25638506835224,[(303, 2011633689807),(175, 2095882480685)],[431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨22,2904558431416,0,26141025882744,[(431, -502519047520),(319, 2299009931208),(191, 2395294263640)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨23,0,0,0,[(447, 26141025882744),(383, 2586386172609),(255, 2694706046595)],[511]⟩]))))))).toArray,[3,5,7,15,31,47,63,95,127,143,159,175,191,223,255,303,319,383,431,447]⟩
def initial : Sparse.Cells := [(23, 90, 157482818130510),(22, 36, -795585079385898),(21, 9, -200455276944828),(20, 18, -47071623775854),(19, 9, -219365597551242),(18, 3, -73304692842507),(17, 36, -84501779270904),(16, 9, -81465813911232),(15, 18, -435047919588540),(14, 6, -145760780055852),(13, 6, -171417823469271),(12, 3, -85103530561227),(11, 9, -58391881659324),(10, 3, -38074345630854),(9, 6, -157317087093105),(8, 3, -78694104935697),(7, 3, -90356397396342),(6, 3, -89414174182242),(5, 3, -77137825233186),(4, 1, -25714559475831),(3, 2, -51429118951662),(2, 1, -25715860185677),(1, 1, -25715860185677),(0, 1, -25716510540600)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,3,[]⟩,⟨127,2,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10611

namespace NOTTKernel.R10611
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10611

namespace NOTTKernel.R10611
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10611

namespace NOTTKernel.R10611
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10611

namespace NOTTKernel.R10611
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10611

namespace NOTTKernel.R10611
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10611

namespace NOTTKernel.R10611
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,15,47],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10611
