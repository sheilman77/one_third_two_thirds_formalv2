import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08371
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,31,11,143],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10082984585545,[],[[26098280552200000,3,5,6,5],[48695085972390000,7,6,7],[26408778048090000000,1,8],[2237851301935000000000,5,7,8],[92205095050000000,1,0],[92205095050000000,1,1],[92205095050000000,1,2],[92205095050000000,1,3],[92205095050000000,1,4],[92205095050000000,1,5],[92205095050000000,1,6],[92205095050000000,1,7]]⟩
def wire : List Int := (([9,7,-26054224757410,32,0,0,0,2714641880847,0,0,1,1,0,2705421371342,0,1,0,9220509505,2,1,0,2705421371342,0,1,0,9220509505,3,2,1,2696200861837,0,2,2,18441019010,1,18441019010,5,2,1,2720472262751,0,1,1,-30101782818,7,3,1,2711251753246] ++ ([0,2,5,27661528515,3,-45152674227,11,3,1,6135148016111,0,1,3,-10316841462822,15,4,1,6150198907520,0,2,11,-60203565636,7,-13755788617096,21,3,1,2711251753246,0,1,5,27661528515,23,4,1,2702031243741,0,2,21,36882038020,7,36882038020,31,5,1,6140978398015,0,2] ++ [23,-17194735771370,15,46102547525,37,3,1,2425997546811,0,1,5,883424147820,39,4,1,2416777037306,0,2,37,36882038020,7,1177898863760,47,5,1,5855724191580,0,2,39,-17194735771370,15,1472373579700,53,4,1,2416777037306,0,2,37,36882038020,21,1177898863760,55,5,1,2407556527801,0,3])) ++ (([53,46102547525,39,46102547525,23,1472373579700,63,6,1,5846503682075,0,3,55,-20633682925644,47,55323057030,31,1766848295640,95,6,1,312915734950,0,1,31,34968375978390,127,7,1,18441019010,0,2,95,2061323011580,63,40796438641455,139,4,1,6519733499975,0,1,11,-1538341935456,143,5,1,6534784391384] ++ [0,2,139,-75254457045,15,-1922927419320,159,6,1,6525563881879,0,2,143,55323057030,31,-2307512903184,175,6,1,6240309675444,0,2,143,1766848295640,47,-2307512903184,191,7,1,6231089165939,0,3,175,64543566535,159,2061323011580,63,-2692098387048,223,7,1,697501218814,0,2,159,40796438641455,95,-2692098387048]) ++ ([255,8,1,403026502874,0,3,223,2355797727520,191,46624501304520,127,-3076683870912,399,6,1,6131757888510,0,1,143,2418159017244,415,7,1,6122537379005,0,2,399,64543566535,159,2821185520118,431,7,1,5837283172570,0,2,399,2061323011580,175,2821185520118,447,8,1,5828062663065,0,3,431,73764076040] ++ [415,2355797727520,191,3224212022992,479,8,1,294474715940,0,2,415,46624501304520,223,3224212022992,511,9,1,0,0,3,479,2650272443460,447,52452563967585,255,3627238525866])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,139,143,159,175,191,223,255,399,415,431,447,479,511],32,511,-26054224757410,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2714641880847,0,20404908765862,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,139,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (HAppend.hAppend [⟨1,2705421371342,0,20395688256357,[(0, 9220509505)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,139,143,159,175,191,223,255,399,415,431,447,479,511]⟩] [⟨2,2705421371342,0,20395688256357,[(0, 9220509505)],[2,3,7,11,15,23,31,39,47,55,63,95,127,139,143,159,175,191,223,255,399,415,431,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2696200861837,0,20377247237347,[(2, 18441019010),(1, 18441019010)],[3,7,11,15,23,31,39,47,55,63,95,127,139,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2720472262751,0,20450061440089,[(1, -30101782818)],[5,7,15,21,23,31,37,39,47,53,55,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,2711251753246,0,20422399911574,[(5, 27661528515),(3, -45152674227)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,6135148016111,0,37566152626813,[(3, -10316841462822)],[11,15,31,47,63,95,127,139,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,6150198907520,0,37626356192449,[(11, -60203565636),(7, -13755788617096)],[15,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,2711251753246,0,20422399911574,[(5, 27661528515)],[21,23,31,53,55,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,2702031243741,0,20385517873554,[(21, 36882038020),(7, 36882038020)],[23,31,55,63,95,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6140978398015,0,37580253644924,[(23, -17194735771370),(15, 46102547525)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,2425997546811,0,20796294956310,[(5, 883424147820)],[37,39,47,53,55,63,127,175,191,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,2416777037306,0,20759412918290,[(37, 36882038020),(7, 1177898863760)],[39,47,55,63,127,175,191,255,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,5855724191580,0,41402316353439,[(39, -17194735771370),(15, 1472373579700)],[47,63,127,175,191,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,2416777037306,0,20759412918290,[(37, 36882038020),(21, 1177898863760)],[53,55,63,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,2407556527801,0,20713310370765,[(53, 46102547525),(39, 46102547525),(23, 1472373579700)],[55,63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,5846503682075,0,41346993296409,[(55, -20633682925644),(47, 55323057030),(31, 1766848295640)],[63,127,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,312915734950,0,2611877666534,[(31, 34968375978390)],[95,127,223,255,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,18441019010,0,550554654954,[(95, 2061323011580),(63, 40796438641455)],[127,255,511]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨19,6519733499975,0,46650991707892,[(11, -1538341935456)],[139,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,6534784391384,0,46726246164937,[(139, -75254457045),(15, -1922927419320)],[143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨21,6525563881879,0,46670923107907,[(143, 55323057030),(31, -2307512903184)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,6240309675444,0,50316283396921,[(143, 1766848295640),(47, -2307512903184)],[175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨23,6231089165939,0,50251739830386,[(175, 64543566535),(159, 2061323011580),(63, -2692098387048)],[191,255,447,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,697501218814,0,5874484466452,[(159, 40796438641455),(95, -2692098387048)],[223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,403026502874,0,3627238525866,[(223, 2355797727520),(191, 46624501304520),(127, -3076683870912)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 143 (default : Site)) [⟨26,6131757888510,0,49339317314515,[(143, 2418159017244)],[399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,6122537379005,0,49274773747980,[(399, 64543566535),(159, 2821185520118)],[415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,5837283172570,0,52526328043625,[(399, 2061323011580),(175, 2821185520118)],[431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,5828062663065,0,52452563967585,[(431, 73764076040),(415, 2355797727520),(191, 3224212022992)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,294474715940,0,2650272443460,[(415, 46624501304520),(223, 3224212022992)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,0,0,0,[(479, 2650272443460),(447, 52452563967585),(255, 3627238525866)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,139,143,159,175,191,223,255,399,415,431,447,479]⟩
def initial : Sparse.Cells := [(31, 276, 2461436607801150),(30, 48, 189859185252478),(29, 106, -3970239551503755),(28, 23, -840987044837965),(27, 23, -878355345880950),(26, 7, -260866984818774),(25, 122, 112109016046685),(24, 25, -84754299445332),(23, 60, -2500229803646240),(22, 16, -639688289422139),(21, 16, -663079134349809),(20, 7, -277794097939482),(19, 2, -75763493254346),(18, 37, -45434599097199),(17, 9, -50189297875371),(16, 28, -1156097490286788),(15, 10, -247761008100016),(14, 2, -50024345483331),(13, 9, -353494513423481),(12, 4, -99811979562055),(11, 1, -25191681882903),(10, 9, -364904681680881),(9, 4, -104090792658580),(8, 1, -26047444502208),(7, 5, -192265458674446),(6, 2, -72686809383434),(5, 3, -78190876308452),(4, 1, -26075106030723),(3, 2, -52053126457790),(2, 1, -26045004247905),(1, 1, -26045004247905),(0, 1, -26054224757410)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,5,[]⟩,⟨5,8,[]⟩,⟨7,4,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,8,[]⟩,⟨23,4,[]⟩,⟨31,0,[]⟩,⟨37,4,[]⟩,⟨39,2,[]⟩,⟨47,0,[]⟩,⟨53,2,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨95,4,[]⟩,⟨127,1,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨399,0,[]⟩,⟨415,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08371

namespace NOTTKernel.R08371
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08371

namespace NOTTKernel.R08371
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08371

namespace NOTTKernel.R08371
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08371

namespace NOTTKernel.R08371
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08371

namespace NOTTKernel.R08371
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08371

namespace NOTTKernel.R08371
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,31,11,143],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08371
