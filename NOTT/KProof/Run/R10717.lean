import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10717
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,31,15,15],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10036953837730,[],[[13968046300100000,7,5,6],[29795097671730000,7,6,7],[26476747185550000,7,7,8],[14880054421310000000,32,8,200,1849,9245,3],[41059819700000000,1,0],[41059819700000000,1,1],[41059819700000000,1,2],[41059819700000000,1,3],[41059819700000000,1,4],[41059819700000000,1,5],[41059819700000000,1,6],[41059819700000000,1,7],[41059819700000000,1,8]]⟩
def wire : List Int := (([9,7,-24787573184592,26,0,0,0,3012964721989,0,0,1,1,0,3008858740019,0,1,0,4105981970,2,1,0,3008858740019,0,1,0,4105981970,3,2,1,3004752758049,0,2,2,8211963940,1,8211963940,5,2,1,3004752758049,0,1,1,8211963940,7,3,1,3000646776079] ++ ([0,2,5,12317945910,3,12317945910,15,4,1,4395177498037,0,1,7,-5578122887832,31,5,1,4738247306856,0,1,15,-1715349044095,63,6,1,2990160904088,0,1,31,10488518416608,95,6,1,2410879035093,0,1,31,13964209630578,127,7,1,662792632325,0,2,95,12236604819376,63,16291577902341] ++ [143,5,1,4064827013389,0,1,15,1651752423240,159,6,1,4407896822208,0,2,143,-2058418852914,31,1982102907888,191,7,1,2659810419440,0,2,159,12236604819376,63,2312453392536,223,7,1,2080528550445,0,2,159,16291577902341,95,2312453392536,255,8,1,332442147677,0,3,223,13984691222144,191,18618946174104])) ++ ([127,2642803877184,271,5,1,4062735350360,0,1,15,1662210738385,287,6,1,4405805159179,0,2,271,-2058418852914,31,1994652886062,319,7,1,2657718756411,0,2,287,12236604819376,63,2327095033739,351,7,1,2078436887416,0,2,287,16291577902341,95,2327095033739,383,8,1,330350484648,0,3,351,13984691222144] ++ ([319,18618946174104,127,2659537181416,399,6,1,3732384865712,0,2,271,1982102907888,143,1994652886062,415,7,1,4075454674531,0,3,399,-2401488661733,287,2312453392536,159,2327095033739,447,8,1,2327368271763,0,3,415,13984691222144,319,2642803877184,191,2659537181416,479,8,1,1748086402768,0,3,415,18618946174104,351,2642803877184] ++ [223,2659537181416,511,9,1,0,0,4,479,15732777624912,447,20946314445867,383,2973154361832,255,2991979329093])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,95,127,143,159,191,223,255,271,287,319,351,383,399,415,447,479,511],26,511,-24787573184592,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3012964721989,0,24564669953095,[],[0,1,2,3,5,7,15,31,63,95,127,143,159,191,223,255,271,287,319,351,383,399,415,447,479,511]⟩] (HAppend.hAppend [⟨1,3008858740019,0,24560563971125,[(0, 4105981970)],[1,3,5,7,15,31,63,95,127,143,159,191,223,255,271,287,319,351,383,399,415,447,479,511]⟩] [⟨2,3008858740019,0,24560563971125,[(0, 4105981970)],[2,3,7,15,31,63,95,127,143,159,191,223,255,271,287,319,351,383,399,415,447,479,511]⟩])) (HAppend.hAppend [⟨3,3004752758049,0,24552352007185,[(2, 8211963940),(1, 8211963940)],[3,7,15,31,63,95,127,143,159,191,223,255,271,287,319,351,383,399,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3004752758049,0,24552352007185,[(1, 8211963940)],[5,7,15,31,63,95,127,143,159,191,223,255,271,287,319,351,383,399,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3000646776079,0,24540034061275,[(5, 12317945910),(3, 12317945910)],[7,15,31,63,95,127,143,159,191,223,255,271,287,319,351,383,399,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,4395177498037,0,30118156949107,[(7, -5578122887832)],[15,31,63,95,127,143,159,191,223,255,271,287,319,351,383,399,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,4738247306856,0,31833505993202,[(15, -1715349044095)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨8,2990160904088,0,21924269445589,[(31, 10488518416608)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨9,2410879035093,0,17869296362624,[(31, 13964209630578)],[95,127,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,662792632325,0,5632691543248,[(95, 12236604819376),(63, 16291577902341)],[127,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,4064827013389,0,31209829600664,[(15, 1651752423240)],[143,159,191,223,255,399,415,447,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨12,4407896822208,0,33268248453578,[(143, -2058418852914),(31, 1982102907888)],[159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,2659810419440,0,21610925503197,[(159, 12236604819376),(63, 2312453392536)],[191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,2080528550445,0,16976670551237,[(159, 16291577902341),(95, 2312453392536)],[223,255,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨15,332442147677,0,2991979329093,[(223, 13984691222144),(191, 18618946174104),(127, 2642803877184)],[255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,4062735350360,0,31191004633403,[(15, 1662210738385)],[271,287,319,351,383,399,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,4405805159179,0,33249423486317,[(271, -2058418852914),(31, 1994652886062)],[287,319,351,383,415,447,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨18,2657718756411,0,21592100535936,[(287, 12236604819376),(63, 2327095033739)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,2078436887416,0,16957845583976,[(287, 16291577902341),(95, 2327095033739)],[351,383,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,330350484648,0,2973154361832,[(351, 13984691222144),(319, 18618946174104),(127, 2659537181416)],[383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,3732384865712,0,31950235137283,[(271, 1982102907888),(143, 1994652886062)],[399,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,4075454674531,0,34351723799016,[(399, -2401488661733),(287, 2312453392536),(159, 2327095033739)],[415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,2327368271763,0,20946314445867,[(415, 13984691222144),(319, 2642803877184),(191, 2659537181416)],[447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨24,1748086402768,0,15732777624912,[(415, 18618946174104),(351, 2642803877184),(223, 2659537181416)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,0,0,0,[(479, 15732777624912),(447, 20946314445867),(383, 2973154361832),(255, 2991979329093)],[511]⟩]))))))).toArray,[3,5,7,15,31,63,95,127,143,159,191,223,255,271,287,319,351,383,399,415,447,479]⟩
def initial : Sparse.Cells := [(25, 120, 479565362973810),(24, 36, -392745707791338),(23, 36, -545676121206018),(22, 18, -511609018312224),(21, 6, -160174204216899),(20, 24, -22648515863277),(19, 9, -131942920168410),(18, 9, -166699832308110),(17, 6, -182397073901310),(16, 3, -86036548326657),(15, 24, -22974815295801),(14, 9, -132055869971976),(13, 9, -166812782111676),(12, 6, -182466098781267),(11, 3, -86067923272092),(10, 6, -33395723041485),(9, 3, -54276598782363),(8, 3, -64703672424273),(7, 3, -96169227674097),(6, 3, -91023180541812),(5, 3, -74288811878316),(4, 1, -24775255238682),(3, 2, -49550510477364),(2, 1, -24783467202622),(1, 1, -24783467202622),(0, 1, -24787573184592)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨399,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10717

namespace NOTTKernel.R10717
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10717

namespace NOTTKernel.R10717
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10717

namespace NOTTKernel.R10717
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10717

namespace NOTTKernel.R10717
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10717

namespace NOTTKernel.R10717
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10717

namespace NOTTKernel.R10717
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,31,15,15],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10717
