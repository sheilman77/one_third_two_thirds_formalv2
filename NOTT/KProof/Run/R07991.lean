import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07991
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,31,63,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10052649274736,[],[[21711450207400000,3,6,7,6],[49916977425510000,7,7,8],[479118775537600000,6,8],[58499194150000000,1,0],[58499194150000000,1,1],[58499194150000000,1,2],[58499194150000000,1,3],[58499194150000000,1,4],[58499194150000000,1,5],[58499194150000000,1,6],[58499194150000000,1,7],[58499194150000000,1,8]]⟩
def wire : List Int := (([9,3,-46729009359525,24,0,0,0,4843837030108,0,0,1,1,1,6524254045855,0,1,0,-1680417015747,2,1,1,4837987110693,0,1,0,5849919415,3,2,1,6518404126440,0,2,2,-3360834031494,1,11699838830,5,2,1,6518404126440,0,1,1,11699838830,7,3,1,6512554207025] ++ [0,2,5,17549758245,3,17549758245,15,4,1,6506704287610,0,1,7,23399677660,31,5,1,6521046016888,0,1,15,-71708646390,63,6,1,6515196097473,0,1,31,35099516490,95,6,1,6277889946707,0,1,31,1458936421086,127,7,1,6272040027292,0,2,95,40949435905,63,1702092491267]) ++ ([191,7,1,494076463670,0,1,63,42147837436621,255,8,1,250920393489,0,2,191,1945248561448,127,48168957070424,257,2,1,6273333652366,0,1,1,501840786978,259,3,1,6267483732951,0,2,257,17549758245,3,752761180467,261,3,1,6267483732951,0,2,257,17549758245,5,752761180467,263,4] ++ ([1,6261633813536,0,3,261,23399677660,259,23399677660,7,1003681573956,271,5,1,6255783894121,0,2,263,29249597075,15,1254601967445,287,6,1,6270125623399,0,2,271,-86050375668,31,1505522360934,319,7,1,6264275703984,0,2,287,40949435905,63,1756442754423,351,7,1,6026969553218,0,2,287,1702092491267] ++ [95,1756442754423,383,8,1,6021119633803,0,3,351,46799355320,319,1945248561448,127,2007363147912,447,8,1,243156070181,0,2,319,48168957070424,191,2007363147912,511,9,1,0,0,3,447,2188404631629,383,54190076704227,255,2258283541401])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,95,127,191,255,257,259,261,263,271,287,319,351,383,447,511],24,511,-46729009359525,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4843837030108,0,42992961410088,[],[0,1,2,3,5,7,15,31,63,95,127,191,255,257,259,261,263,271,287,319,351,383,447,511]⟩] [⟨1,6524254045855,0,46359645360997,[(0, -1680417015747)],[1,3,5,7,15,31,63,95,127,191,255,257,259,261,263,271,287,319,351,383,447,511]⟩]) (HAppend.hAppend [⟨2,4837987110693,0,42987111490673,[(0, 5849919415)],[2,3,7,15,31,63,95,127,191,255,259,263,271,287,319,351,383,447,511]⟩] (HAppend.hAppend [⟨3,6518404126440,0,46347945522167,[(2, -3360834031494),(1, 11699838830)],[3,7,15,31,63,95,127,191,255,259,263,271,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,6518404126440,0,46347945522167,[(1, 11699838830)],[5,7,15,31,63,95,127,191,255,261,263,271,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,6512554207025,0,46330395763922,[(5, 17549758245),(3, 17549758245)],[7,15,31,63,95,127,191,255,263,271,287,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,6506704287610,0,46306996086262,[(7, 23399677660)],[15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,6521046016888,0,46378704732652,[(15, -71708646390)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨8,6515196097473,0,46343605216162,[(31, 35099516490)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨9,6277889946707,0,50468190047730,[(31, 1458936421086)],[95,127,255,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨10,6272040027292,0,50427240611825,[(95, 40949435905),(63, 1702092491267)],[127,255,383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨11,494076463670,0,4195767779541,[(63, 42147837436621)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨12,250920393489,0,2258283541401,[(191, 1945248561448),(127, 48168957070424)],[255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,6273333652366,0,50382459795270,[(1, 501840786978)],[257,259,261,263,271,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨14,6267483732951,0,50364910037025,[(257, 17549758245),(3, 752761180467)],[259,263,271,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,6267483732951,0,50364910037025,[(257, 17549758245),(5, 752761180467)],[261,263,271,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,6261633813536,0,50341510359365,[(261, 23399677660),(259, 23399677660),(7, 1003681573956)],[263,271,287,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,6255783894121,0,50312260762290,[(263, 29249597075),(15, 1254601967445)],[271,287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,6270125623399,0,50398311137958,[(271, -86050375668),(31, 1505522360934)],[287,319,351,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,6264275703984,0,50357361702053,[(287, 40949435905),(63, 1756442754423)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,6026969553218,0,54236876059547,[(287, 1702092491267),(95, 1756442754423)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨21,6021119633803,0,54190076704227,[(351, 46799355320),(319, 1945248561448),(127, 2007363147912)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨22,243156070181,0,2188404631629,[(319, 48168957070424),(191, 2007363147912)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨23,0,0,0,[(447, 2188404631629),(383, 54190076704227),(255, 2258283541401)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,31,63,95,127,191,255,257,259,261,263,271,287,319,351,383,447]⟩
def initial : Sparse.Cells := [(23, 69, 381712908635088),(22, 20, -6812854542297),(21, 40, -1833364309529520),(20, 17, -783756787377775),(19, 17, -811284300866631),(18, 14, -670260495606097),(17, 11, -526858784380608),(16, 8, -384099988822770),(15, 2, -95535001186024),(14, 3, -144866233477161),(13, 1, -47907585588294),(12, 9, -9805639967364),(11, 3, -20422913316610),(10, 6, -284232214757642),(9, 3, -142594914912685),(8, 3, -146866425626473),(7, 3, -146971724175943),(6, 3, -146756598236773),(5, 3, -146826797269753),(4, 1, -48397726536442),(3, 2, -98481720008046),(2, 1, -46723159440110),(1, 1, -48409426375272),(0, 1, -46729009359525)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,2,[1]⟩,⟨255,0,[]⟩,⟨257,0,[]⟩,⟨259,0,[]⟩,⟨261,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07991

namespace NOTTKernel.R07991
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07991

namespace NOTTKernel.R07991
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07991

namespace NOTTKernel.R07991
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07991

namespace NOTTKernel.R07991
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07991

namespace NOTTKernel.R07991
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07991

namespace NOTTKernel.R07991
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,31,63,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07991
