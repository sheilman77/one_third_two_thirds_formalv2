import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02023
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,7,7,127],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010442958416,[],[[326029236198500000,0,4,5],[95134460063500000,4,3,4],[126025773128400000,4,4,5],[22640526530480000,7,5,6],[12615631010860000000,1,7],[1003794921764000000000,5,6,7],[13053698020000000,1,0],[13053698020000000,1,1],[13053698020000000,1,2],[13053698020000000,1,3],[13053698020000000,1,4],[13053698020000000,1,5],[13053698020000000,1,6]]⟩
def wire : List Int := (([8,2,-11330806384095,28,0,0,0,1270700689696,0,0,1,1,0,1338653206821,0,1,0,-67952517125,2,1,1,1430399969658,0,1,0,-159699279962,3,2,1,1498352486783,0,2,2,-135905034250,1,-319398559924,5,2,1,1337347837019,0,1,1,2610739604,7,3,1,3155319088499] ++ ([0,2,5,-5453913754440,3,-4970899805148,9,2,1,316745349458,0,1,1,2043815714726,11,3,1,476444629420,0,2,9,-479097839886,3,3065723572089,13,3,1,315439979656,0,2,9,3916109406,5,3065723572089,15,4,1,2133411231136,0,3,13,-7271885005920,11,-6627866406864,7,4087631429452,18,2] ++ [1,959176819444,0,1,2,942446300428,19,3,1,1027129336569,0,2,18,-203857551375,3,1413669450642,23,4,1,2684095938285,0,2,19,-6627866406864,7,1884892600856,27,4,1,5221479206,0,2,19,4087631429452,11,1884892600856,31,5,1,1662188080922,0,3,27,-8284833008580,23,5109539286815,15,2356115751070])) ++ ([39,4,1,1495741747181,0,1,7,9898601727257,47,5,1,473833889818,0,2,39,5109539286815,15,11558179068575,55,5,1,1024518596967,0,2,39,2356115751070,23,8297886706590,63,6,1,2610739604,0,3,55,6131447144178,47,2827338901284,31,9957464047908,71,4,1,3410476528217,0,1,7,-1020629758872] ++ ([79,5,1,2388568670854,0,2,71,5109539286815,15,-1275787198590,87,5,1,2939253378003,0,2,71,2356115751070,23,-1275787198590,95,6,1,1917345520640,0,3,87,6131447144178,79,2827338901284,31,-1530944638308,103,5,1,1750899186899,0,2,71,11558179068575,39,-1275787198590,111,6,1,728991329536,0,3] ++ [103,6131447144178,79,13217756409893,47,-1530944638308,119,6,1,1279676036685,0,3,103,2827338901284,87,9957464047908,55,-1530944638308,127,7,1,257768179322,0,4,119,7153355001541,111,3298562051498,95,11617041389226,63,-1786102078026,255,8,1,0,0,1,127,2062145434576])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,255],28,255,-11330806384095,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1270700689696,0,5330332354449,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,255]⟩] (HAppend.hAppend [⟨1,1338653206821,0,5398284871574,[(0, -67952517125)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,255]⟩] [⟨2,1430399969658,0,6763385534573,[(0, -159699279962)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,255]⟩])) (HAppend.hAppend [⟨3,1498352486783,0,6899290568823,[(2, -135905034250),(1, -319398559924)],[3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1337347837019,0,8383461721697,[(1, 2610739604)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3155319088499,0,16590269808174,[(5, -5453913754440),(3, -4970899805148)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,316745349458,0,3354469156848,[(1, 2043815714726)],[9,11,13,15,27,31,47,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,476444629420,0,3833566996734,[(9, -479097839886),(3, 3065723572089)],[11,15,27,31,47,63,79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,315439979656,0,5317738149608,[(9, 3916109406),(5, 3065723572089)],[13,15,31,47,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,2133411231136,0,12589623155528,[(13, -7271885005920),(11, -6627866406864),(7, 4087631429452)],[15,31,47,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,959176819444,0,5832448273955,[(2, 942446300428)],[18,19,23,27,31,55,63,87,95,119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨11,1027129336569,0,6036305825330,[(18, -203857551375),(3, 1413669450642)],[19,23,27,31,55,63,87,95,119,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,2684095938285,0,14705377207318,[(19, -6627866406864),(7, 1884892600856)],[23,31,55,63,87,95,119,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,5221479206,0,1948674395878,[(19, 4087631429452),(11, 1884892600856)],[27,31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,1662188080922,0,10233507404458,[(27, -8284833008580),(23, 5109539286815),(15, 2356115751070)],[31,63,95,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,1495741747181,0,8212921544649,[(7, 9898601727257)],[39,47,55,63,103,111,119,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨16,473833889818,0,3103382257834,[(39, 5109539286815),(15, 11558179068575)],[47,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,1024518596967,0,6407490500728,[(39, 2356115751070),(23, 8297886706590)],[55,63,119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,2610739604,0,276043356550,[(55, 6131447144178),(47, 2827338901284),(31, 9957464047908)],[63,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,3410476528217,0,21529080235095,[(7, -1020629758872)],[71,79,87,95,103,111,119,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,2388568670854,0,16506525725086,[(71, 5109539286815),(15, -1275787198590)],[79,95,111,127,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,2939253378003,0,19172964484025,[(71, 2356115751070),(23, -1275787198590)],[87,95,119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,1917345520640,0,13679186823802,[(87, 6131447144178),(79, 2827338901284),(31, -1530944638308)],[95,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,1750899186899,0,11492154630252,[(71, 11558179068575),(39, -1275787198590)],[103,111,119,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,728991329536,0,5360707486074,[(103, 6131447144178),(79, 13217756409893),(47, -1530944638308)],[111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,1279676036685,0,9215500436117,[(103, 2827338901284),(87, 9957464047908),(55, -1530944638308)],[119,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,257768179322,0,2062145434576,[(119, 7153355001541),(111, 3298562051498),(95, 11617041389226),(63, -1786102078026)],[127,255]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨27,0,0,0,[(127, 2062145434576)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩
def initial : Sparse.Cells := [(27, 132, 129770016661873),(26, 132, -142433180702159),(25, 24, -158627706228419),(24, 28, -72229764965968),(23, 6, -42791767856496),(22, 40, -512125437822097),(21, 9, -149419192177747),(20, 11, -165105517028841),(19, 3, -53198318962419),(18, 40, -56728101612603),(17, 9, -59219454288280),(16, 11, -29676092433134),(15, 3, -20440624504032),(14, 20, -253265588061075),(13, 6, -40398736123900),(12, 6, -95634497276998),(11, 3, -31269146173171),(10, 1, -10548059363629),(9, 8, -117029518338147),(8, 2, -17681451666615),(7, 3, -27047162041653),(6, 1, -9354943186494),(5, 3, -50136429685803),(4, 1, -11396148161616),(3, 2, -23344568159451),(2, 1, -11490505664057),(1, 1, -11398758901220),(0, 1, -11330806384095)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,34,[]⟩,⟨3,18,[]⟩,⟨5,2,[]⟩,⟨7,0,[]⟩,⟨9,32,[]⟩]
def batchB005 : List Choice := [⟨11,11,[]⟩,⟨13,5,[]⟩,⟨15,4,[]⟩,⟨18,15,[]⟩,⟨19,11,[]⟩,⟨23,4,[]⟩,⟨27,11,[8]⟩,⟨31,2,[]⟩,⟨39,4,[]⟩,⟨47,2,[]⟩,⟨55,2,[]⟩,⟨63,3,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R02023

namespace NOTTKernel.R02023
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02023

namespace NOTTKernel.R02023
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02023

namespace NOTTKernel.R02023
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02023

namespace NOTTKernel.R02023
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02023

namespace NOTTKernel.R02023
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02023

namespace NOTTKernel.R02023
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R02023

namespace NOTTKernel.R02023
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,7,7,127],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02023
