import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05263
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,31,23,511],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10041949890850,[],[[38125345315860000,7,6,7],[30937327342070000,7,7,8],[17549879449330000000,1,9],[1342939778359000000000,5,8,9],[41949890850000000,1,0],[41949890850000000,1,1],[41949890850000000,1,2],[41949890850000000,1,3],[41949890850000000,1,4],[41949890850000000,1,5],[41949890850000000,1,6],[41949890850000000,1,7],[41949890850000000,1,8]]⟩
def wire : List Int := ((([10,2,-17875961300108,35,0,0,0,1792742846696,0,0,1,1,0,1788547857611,0,1,0,4194989085,2,1,1,1788547857611,0,1,0,4194989085,3,2,1,1784352868526,0,2,2,8389978170,1,8389978170,5,2,1,1784352868526,0,1,1,8389978170,7,3,1,1780157879441] ++ [0,2,5,12584967255,3,12584967255,9,2,1,1784352868526,0,1,1,8389978170,11,3,1,1780157879441,0,2,9,12584967255,3,12584967255,13,3,1,1780157879441,0,2,9,12584967255,5,12584967255,15,4,1,1775962890356,0,3,13,16779956340,11,16779956340,7,16779956340,23,4]) ++ ([1,3887849939803,0,1,7,-8430768241448,31,5,1,4831260408544,0,2,23,-4717052343705,15,-15276487590940,35,3,1,1780157879441,0,1,3,12584967255,39,4,1,1775962890356,0,2,35,16779956340,7,16779956340,43,4,1,1775962890356,0,2,35,16779956340,11,16779956340,47,5,1,1771767901271] ++ [0,3,43,20974945425,39,20974945425,15,20974945425,55,5,1,3883654950718,0,2,39,-10538460301810,23,20974945425,63,6,1,4827065419459,0,3,55,-5660462812446,47,-18331785109128,31,25169934510,95,6,1,66925430048,0,1,31,28586009870976,127,7,1,62730440963,0,2,95,29364923595,63,33350344849472])) ++ (([159,6,1,4776919945751,0,1,31,326042776758,191,7,1,4772724956666,0,2,159,29364923595,63,380383239551,223,7,1,12584967255,0,2,159,33350344849472,95,380383239551,255,8,1,8389978170,0,3,223,33559912680,191,38114679827968,127,434723702344,279,5,1,4291508128207,0,1,23,-2018290942020] ++ [287,6,1,5234918596948,0,2,279,-5660462812446,31,-2421949130424,311,6,1,4287313139122,0,2,279,25169934510,55,-2421949130424,319,7,1,5230723607863,0,3,311,-6603873281187,287,29364923595,63,-2825607318828,351,7,1,470583618452,0,2,287,33350344849472,95,-2825607318828,383,8,1,466388629367,0,3]) ++ ([351,33559912680,319,38114679827968,127,-3229265507232,415,7,1,5180578134155,0,2,287,380383239551,159,-2825607318828,447,8,1,5176383145070,0,3,415,33559912680,319,434723702344,191,-3229265507232,479,8,1,416243155659,0,3,415,38114679827968,351,434723702344,223,-3229265507232,511,9,1,412048166574,0,4,479,37754901765] ++ [447,42879014806464,383,489064165137,255,-3632923695636,1023,10,1,0,0,1,511,4120481665740])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,279,287,311,319,351,383,415,447,479,511,1023],35,1023,-17875961300108,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1792742846696,0,14252973293221,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,279,287,311,319,351,383,415,447,479,511,1023]⟩] [⟨1,1788547857611,0,14248778304136,[(0, 4194989085)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,279,287,311,319,351,383,415,447,479,511,1023]⟩]) (HAppend.hAppend [⟨2,1788547857611,0,14248778304136,[(0, 4194989085)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,279,287,311,319,351,383,415,447,479,511,1023]⟩] [⟨3,1784352868526,0,14240388325966,[(2, 8389978170),(1, 8389978170)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,279,287,311,319,351,383,415,447,479,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1784352868526,0,14240388325966,[(1, 8389978170)],[5,7,13,15,23,31,39,47,55,63,95,127,159,191,223,255,279,287,311,319,351,383,415,447,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,1780157879441,0,14227803358711,[(5, 12584967255),(3, 12584967255)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255,279,287,311,319,351,383,415,447,479,511,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1784352868526,0,14240388325966,[(1, 8389978170)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1780157879441,0,14227803358711,[(9, 12584967255),(3, 12584967255)],[11,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1780157879441,0,14227803358711,[(9, 12584967255),(5, 12584967255)],[13,15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1775962890356,0,14211023402371,[(13, 16779956340),(11, 16779956340),(7, 16779956340)],[15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,3887849939803,0,24770458649606,[(7, -8430768241448)],[23,31,55,63,95,127,159,191,223,255,279,287,311,319,351,383,415,447,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,4831260408544,0,29487510993311,[(23, -4717052343705),(15, -15276487590940)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,1780157879441,0,15978596314557,[(3, 12584967255)],[35,39,43,47,55,63,127,191,255,311,319,383,447,511,1023]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,1775962890356,0,15961816358217,[(35, 16779956340),(7, 16779956340)],[39,47,55,63,127,191,255,311,319,383,447,511,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,1775962890356,0,15961816358217,[(35, 16779956340),(11, 16779956340)],[43,47,63,127,191,255,319,383,447,511,1023]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,1771767901271,0,15940841412792,[(43, 20974945425),(39, 20974945425),(15, 20974945425)],[47,63,127,191,255,319,383,447,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,3883654950718,0,28612163709474,[(39, -10538460301810),(23, 20974945425)],[55,63,127,191,255,311,319,383,447,511,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,4827065419459,0,34272626521920,[(55, -5660462812446),(47, -18331785109128),(31, 25169934510)],[63,127,191,255,319,383,447,511,1023]⟩] (List.replicate 31 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,66925430048,0,901501122335,[(31, 28586009870976)],[95,127,223,255,351,383,479,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,62730440963,0,922281672448,[(95, 29364923595),(63, 33350344849472)],[127,255,383,511,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨20,4776919945751,0,33871462732256,[(31, 326042776758)],[159,191,223,255,415,447,479,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨21,4772724956666,0,38602237798072,[(159, 29364923595),(63, 380383239551)],[191,255,447,511,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨22,12584967255,0,521117882784,[(159, 33350344849472),(95, 380383239551)],[223,255,479,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨23,8389978170,0,487557970104,[(223, 33559912680),(191, 38114679827968),(127, 434723702344)],[255,511,1023]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,4291508128207,0,32282842306875,[(23, -2018290942020)],[279,287,311,319,351,383,415,447,479,511,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,5234918596948,0,37943305119321,[(279, -5660462812446),(31, -2421949130424)],[287,319,351,383,415,447,479,511,1023]⟩] (List.replicate 23 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨26,4287313139122,0,36120352377658,[(279, 25169934510),(55, -2421949130424)],[311,319,383,447,511,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨27,5230723607863,0,42724225658845,[(311, -6603873281187),(287, 29364923595),(63, -2825607318828)],[319,383,447,511,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨28,470583618452,0,4592960269849,[(287, 33350344849472),(95, -2825607318828)],[351,383,479,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨29,466388629367,0,4609545830877,[(351, 33559912680),(319, 38114679827968),(127, -3229265507232)],[383,511,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨30,5180578134155,0,42272916395473,[(287, 380383239551),(159, -2825607318828)],[415,447,479,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨31,5176383145070,0,46999496472204,[(415, 33559912680),(319, 434723702344),(191, -3229265507232)],[447,511,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨32,416243155659,0,4158236567505,[(415, 38114679827968),(351, 434723702344),(223, -3229265507232)],[479,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨33,412048166574,0,4120481665740,[(479, 37754901765),(447, 42879014806464),(383, 489064165137),(255, -3632923695636)],[511,1023]⟩] (HAppend.hAppend (List.replicate 511 (default : Site)) [⟨34,0,0,0,[(511, 4120481665740)],[1023]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,279,287,311,319,351,383,415,447,479,511]⟩
def initial : Sparse.Cells := [(34, 460, 2256407150278021),(33, 460, 360985584037621),(32, 72, -94462481601219),(31, 135, -4869860968721560),(30, 25, -866451880835930),(29, 135, -230516370754105),(28, 25, -94012780260638),(27, 62, -2262162485686959),(26, 11, -324843747427263),(25, 14, -486402208373037),(24, 3, -84899551647198),(23, 118, 127101387106338),(22, 22, -26689067603347),(21, 48, -1614033725213863),(20, 11, -354293357309499),(19, 48, -83285507610388),(18, 11, -43433719273101),(17, 37, -1274137561927296),(16, 8, -220644112540203),(15, 18, -320634656348994),(14, 5, -89170057046290),(13, 5, -89170057046290),(12, 2, -35701582731196),(11, 11, -357879827853837),(10, 3, -78844678821138),(9, 8, -142672091274064),(8, 2, -35701582731196),(7, 3, -53552374096794),(6, 1, -17863376332853),(5, 3, -53552374096794),(4, 1, -17863376332853),(3, 2, -35726752665706),(2, 1, -17871766311023),(1, 1, -17871766311023),(0, 1, -17875961300108)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,23,[]⟩,⟨3,22,[]⟩,⟨5,20,[]⟩,⟨7,18,[]⟩]
def batchB004 : List Choice := [⟨9,19,[]⟩,⟨11,17,[]⟩,⟨13,16,[]⟩,⟨15,15,[]⟩,⟨23,7,[]⟩,⟨31,11,[]⟩,⟨35,4,[]⟩]
def batchB011 : List Choice := [⟨39,2,[]⟩,⟨43,2,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,20,[]⟩,⟨127,3,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,3,[]⟩,⟨255,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨311,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB004 batchB011))⟩
end NOTTKernel.R05263

namespace NOTTKernel.R05263
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05263

namespace NOTTKernel.R05263
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05263

namespace NOTTKernel.R05263
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05263

namespace NOTTKernel.R05263
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05263

namespace NOTTKernel.R05263
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05263

namespace NOTTKernel.R05263
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05263

namespace NOTTKernel.R05263
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB004 passB011))
end NOTTKernel.R05263

namespace NOTTKernel.R05263
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,31,23,511],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05263
