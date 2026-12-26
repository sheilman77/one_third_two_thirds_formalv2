import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04756
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,23,31,15,351],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10046458165690,[],[[128550557107300000,4,6,7],[39228358087760000,7,7,8],[21589741990170000000,1,9],[1768507426328000000000,5,8,9],[868822811375000,13,5,7,8],[46458165690000000,1,0],[46458165690000000,1,1],[46458165690000000,1,2],[46458165690000000,1,3],[46458165690000000,1,4],[46458165690000000,1,5],[46458165690000000,1,6],[46458165690000000,1,7],[46458165690000000,1,8]]⟩
def wire : List Int := ((([10,2,-21799451976603,40,0,0,0,2200786548135,0,0,1,1,0,2196140731566,0,1,0,4645816569,2,1,1,2196140731566,0,1,0,4645816569,3,2,1,2191494914997,0,2,2,9291633138,1,9291633138,5,2,1,2191494914997,0,1,1,9291633138,7,3,1,2186849098428] ++ [0,2,5,13937449707,3,13937449707,9,2,1,2191494914997,0,1,1,9291633138,11,3,1,2186849098428,0,2,9,13937449707,3,13937449707,13,3,1,2186849098428,0,2,9,13937449707,5,13937449707,15,4,1,4925731548459,0,3,13,-10955529800124,11,-10955529800124,7,-10955529800124,23,4]) ++ ([1,2275788087434,0,1,7,-355755956024,31,5,1,5108255343040,0,2,23,-14162336278030,15,-912618972905,35,3,1,1318026287053,0,1,3,2620405883832,39,4,1,1313380470484,0,2,35,18583266276,7,3493874511776,43,4,1,1313380470484,0,2,35,18583266276,11,3493874511776,47,5,1,4052262920515] ++ [0,3,43,-13694412250155,39,-13694412250155,15,4367343139720,55,5,1,1402319459490,0,2,39,-444694945030,23,4367343139720,63,6,1,4234786715096,0,3,55,-16994803533636,47,-1095142767486,31,5240811767664,87,5,1,892051894218,0,1,23,6918680966080,95,6,1,3724519149824,0,2,87,-16994803533636,31,8302417159296])) ++ (([119,6,1,18583266274,0,2,87,5240811767664,55,8302417159296,127,7,1,2851050521880,0,3,119,-19827270789242,95,6114280395608,63,9686153352512,159,6,1,2266496454298,0,1,31,17050553332452,191,7,1,1393027826354,0,2,159,6114280395608,63,19892312221194,223,7,1,882760261082,0,2,159,9686153352512] ++ [95,19892312221194,255,8,1,9291633138,0,3,223,6987749023552,191,11069889545728,127,22734071109936,271,5,1,5306906688010,0,1,15,-1905875697755,287,6,1,5489430482591,0,2,271,-1095142767486,31,-2287050837306,303,6,1,4433438060066,0,2,271,5240811767664,47,-2287050837306,319,7,1,4615961854647,0,3]) ++ ([303,-1277666562067,287,6114280395608,63,-2668225976857,351,7,1,4105694289375,0,2,287,9686153352512,95,-2668225976857,383,8,1,3232225661431,0,3,351,6987749023552,319,11069889545728,127,-3049401116408,415,7,1,2647671593849,0,2,287,19892312221194,159,-2668225976857,447,8,1,1774202965905,0,3,415,6987749023552,319,22734071109936] ++ ([191,-3049401116408,479,8,1,1263935400633,0,3,415,11069889545728,351,22734071109936,223,-3049401116408,511,9,1,390466772689,0,4,479,7861217651496,447,12453625738944,383,25575829998678,255,-3430576255959,863,8,1,3715227516686,0,1,351,3123734181512,895,9,1,2841758888742,0,2,863,7861217651496,383,3514200954201,991,9] ++ [1,873468627944,0,2,863,25575829998678,479,3514200954201,1023,10,1,0,0,3,991,8734686279440,895,28417588887420,511,3904667726890]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,863,895,991,1023],40,1023,-21799451976603,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2200786548135,0,13891540605706,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,863,895,991,1023]⟩] [⟨1,2196140731566,0,13886894789137,[(0, 4645816569)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,863,895,991,1023]⟩]) (HAppend.hAppend [⟨2,2196140731566,0,13886894789137,[(0, 4645816569)],[2,3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,863,895,991,1023]⟩] [⟨3,2191494914997,0,13877603155999,[(2, 9291633138),(1, 9291633138)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,863,895,991,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2191494914997,0,14746425967374,[(1, 9291633138)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,863,895,991,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2186849098428,0,14732488517667,[(5, 13937449707),(3, 13937449707)],[7,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,863,895,991,1023]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,2191494914997,0,20154550181695,[(1, 9291633138)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,863,895,991,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2186849098428,0,20140612731988,[(9, 13937449707),(3, 13937449707)],[11,15,31,43,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,863,895,991,1023]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2186849098428,0,22330398406418,[(9, 13937449707),(5, 13937449707)],[13,15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,863,895,991,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4925731548459,0,33285928206542,[(13, -10955529800124),(11, -10955529800124),(7, -10955529800124)],[15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,863,895,991,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,2275788087434,0,15540384525369,[(7, -355755956024)],[23,31,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511,863,895,991,1023]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,5108255343040,0,34198547179447,[(23, -14162336278030),(15, -912618972905)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,863,895,991,1023]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,1318026287053,0,11257197272167,[(3, 2620405883832)],[35,39,43,47,55,63,119,127,191,255,303,319,383,447,511,895,1023]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,1313380470484,0,11238614005891,[(35, 18583266276),(7, 3493874511776)],[39,47,55,63,119,127,191,255,303,319,383,447,511,895,1023]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,1313380470484,0,16646738220212,[(35, 18583266276),(11, 3493874511776)],[43,47,63,127,191,255,303,319,383,447,511,895,1023]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,4052262920515,0,30341150470367,[(43, -13694412250155),(39, -13694412250155),(15, 4367343139720)],[47,63,127,191,255,303,319,383,447,511,895,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,1402319459490,0,11683308950921,[(39, -444694945030),(23, 4367343139720)],[55,63,119,127,191,255,319,383,447,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,4234786715096,0,31436293237853,[(55, -16994803533636),(47, -1095142767486),(31, 5240811767664)],[63,127,191,255,319,383,447,511,895,1023]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,892051894218,0,8621703559289,[(23, 6918680966080)],[87,95,119,127,223,255,351,383,479,511,863,895,991,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,3724519149824,0,27354152715677,[(87, -16994803533636),(31, 8302417159296)],[95,127,223,255,351,383,479,511,863,895,991,1023]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨20,18583266274,0,3380891791625,[(87, 5240811767664),(55, 8302417159296)],[119,127,255,383,511,895,1023]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,2851050521880,0,23208162580867,[(119, -19827270789242),(95, 6114280395608),(63, 9686153352512)],[127,255,383,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,2266496454298,0,17147993846995,[(31, 17050553332452)],[159,191,223,255,415,447,479,511,991,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,1393027826354,0,11543981016659,[(159, 6114280395608),(63, 19892312221194)],[191,255,447,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨24,882760261082,0,7461840494483,[(159, 9686153352512),(95, 19892312221194)],[223,255,479,511,991,1023]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨25,9291633138,0,474091470931,[(223, 6987749023552),(191, 11069889545728),(127, 22734071109936)],[255,511,1023]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨26,5306906688010,0,41632944377822,[(15, -1905875697755)],[271,287,303,319,351,383,415,447,479,511,863,895,991,1023]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,5489430482591,0,42728087145308,[(271, -1095142767486),(31, -2287050837306)],[287,319,351,383,415,447,479,511,863,895,991,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,4433438060066,0,37814698013703,[(271, 5240811767664),(47, -2287050837306)],[303,319,383,447,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨29,4615961854647,0,39092364575770,[(303, -1277666562067),(287, 6114280395608),(63, -2668225976857)],[319,383,447,511,895,1023]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨30,4105694289375,0,34499956488322,[(287, 9686153352512),(95, -2668225976857)],[351,383,479,511,863,895,991,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨31,3232225661431,0,29480497725568,[(351, 6987749023552),(319, 11069889545728),(127, -3049401116408)],[383,511,895,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨32,2647671593849,0,22835774924114,[(287, 19892312221194),(159, -2668225976857)],[415,447,479,511,991,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨33,1774202965905,0,16358293465834,[(415, 6987749023552),(319, 22734071109936),(191, -3049401116408)],[447,511,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨34,1263935400633,0,11765885378386,[(415, 11069889545728),(351, 22734071109936),(223, -3049401116408)],[479,511,991,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨35,390466772689,0,3904667726890,[(479, 7861217651496),(447, 12453625738944),(383, 25575829998678),(255, -3430576255959)],[511,1023]⟩]) (HAppend.hAppend (List.replicate 351 (default : Site)) (HAppend.hAppend [⟨36,3715227516686,0,34310516278118,[(351, 3123734181512)],[863,895,991,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨37,2841758888742,0,28417588887420,[(863, 7861217651496),(383, 3514200954201)],[895,1023]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨38,873468627944,0,8734686279440,[(863, 25575829998678),(479, 3514200954201)],[991,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨39,0,0,0,[(991, 8734686279440),(895, 28417588887420),(511, 3904667726890)],[1023]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,863,895,991]⟩
def initial : Sparse.Cells := [(39, 891, 4868338236822305),(38, 121, -308153053091834),(37, 210, -4067379069397466),(36, 33, -822474991460169),(35, 560, 32665726082765),(34, 88, -638930135557727),(33, 160, -1871046344541000),(32, 30, -530796658307513),(31, 177, -4126337829330242),(30, 33, -925558219450065),(29, 82, -2705833607292207),(28, 26, -826378830832664),(27, 19, -688969376686271),(26, 8, -277063860600544),(25, 135, -79181351262495),(24, 25, -188661262889677),(23, 48, -561871127075008),(22, 11, -190430728078501),(21, 62, -1444209793897586),(20, 11, -112113786479483),(19, 14, -383270592785524),(18, 3, -45625956201399),(17, 37, -1174713035532373),(16, 8, -148629602855444),(15, 18, -550074549301924),(14, 5, -93126158449815),(13, 5, -93126158449815),(12, 2, -38330217286128),(11, 11, -377986814735473),(10, 3, -66381999099639),(9, 8, -261816855018504),(8, 2, -43543154154378),(7, 3, -65314731231567),(6, 1, -21785514526896),(5, 3, -65314731231567),(4, 1, -21785514526896),(3, 2, -43571029053792),(2, 1, -21794806160034),(1, 1, -21794806160034),(0, 1, -21799451976603)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,92,[]⟩]
def batchB001 : List Choice := [⟨3,63,[]⟩]
def batchB002 : List Choice := [⟨5,35,[]⟩,⟨7,25,[]⟩,⟨9,3,[]⟩,⟨11,2,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,12,[]⟩,⟨31,0,[]⟩]
def batchB010 : List Choice := [⟨35,25,[]⟩,⟨39,8,[]⟩,⟨43,1,[]⟩,⟨47,0,[]⟩,⟨55,4,[]⟩,⟨63,0,[]⟩,⟨87,4,[]⟩,⟨95,0,[]⟩,⟨119,1,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,1,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩,⟨863,0,[]⟩,⟨895,0,[]⟩,⟨991,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB010))⟩
end NOTTKernel.R04756

namespace NOTTKernel.R04756
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04756

namespace NOTTKernel.R04756
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04756

namespace NOTTKernel.R04756
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04756

namespace NOTTKernel.R04756
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04756

namespace NOTTKernel.R04756
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04756

namespace NOTTKernel.R04756
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04756

namespace NOTTKernel.R04756
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04756

namespace NOTTKernel.R04756
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB010))
end NOTTKernel.R04756

namespace NOTTKernel.R04756
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,23,31,15,351],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04756
