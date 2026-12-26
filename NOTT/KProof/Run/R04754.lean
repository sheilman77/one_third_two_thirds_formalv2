import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04754
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,23,31,15,303],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10062739005810,[],[[224505748033600000,4,6,7],[38774712598320000,7,7,8],[22513313809170000000,1,9],[1632413779496000000000,5,8,9],[62739005810000000,1,0],[62739005810000000,1,1],[62739005810000000,1,2],[62739005810000000,1,3],[62739005810000000,1,4],[62739005810000000,1,5],[62739005810000000,1,6],[62739005810000000,1,7],[62739005810000000,1,8]]⟩
def wire : List Int := ((([10,2,-23769360162221,41,0,0,0,2307796486143,0,0,1,1,0,2301522585562,0,1,0,6273900581,2,1,1,2301522585562,0,1,0,6273900581,3,2,1,2295248684981,0,2,2,12547801162,1,12547801162,5,2,1,2295248684981,0,1,1,12547801162,7,3,1,2288974784400] ++ [0,2,5,18821701743,3,18821701743,9,2,1,2295248684981,0,1,1,12547801162,11,3,1,2288974784400,0,2,9,18821701743,3,18821701743,13,3,1,2288974784400,0,2,9,18821701743,5,18821701743,15,4,1,4878860144947,0,3,13,-10359541442188,11,-10359541442188,7,-10359541442188,23,4]) ++ ([1,2446141068388,0,1,7,-628665135952,31,5,1,5199466613504,0,2,23,-13766627725580,15,-1603032342785,35,3,1,2288974784400,0,1,3,18821701743,39,4,1,2282700883819,0,2,35,25095602324,7,25095602324,43,4,1,2282700883819,0,2,35,25095602324,11,25095602324,47,5,1,4872586244366] ++ [0,3,43,-12949426802735,39,-12949426802735,15,31369502905,55,5,1,2439867167807,0,2,39,-785831419940,23,31369502905,63,6,1,5193192712923,0,3,55,-16519953270696,47,-1923638811342,31,37643403486,87,5,1,31369502903,0,1,23,12073857827425,95,6,1,2784695048019,0,2,87,-16519953270696,31,14488629392910])) ++ (([119,6,1,25095602322,0,2,87,37643403486,55,14488629392910,127,7,1,2778421147438,0,3,119,-19273278815812,95,43917304067,63,16903400958395,159,6,1,2433593267228,0,1,31,16595240077656,191,7,1,2427319366647,0,2,159,43917304067,63,19361113423932,223,7,1,18821701743,0,2,159,16903400958395] ++ [95,19361113423932,255,8,1,12547801162,0,3,223,50191204648,191,19318172523880,127,22126986770208,271,5,1,5485229945206,0,1,15,-3031849001295,287,6,1,5805836413763,0,2,271,-1923638811342,31,-3638218801554,303,6,1,5478956044625,0,2,271,37643403486,47,-3638218801554,319,7,1,5799562513182,0,3]) ++ ([303,-2244245279899,287,43917304067,63,-4244588601813,351,7,1,3391064848278,0,2,287,16903400958395,95,-4244588601813,383,8,1,3384790947697,0,3,351,50191204648,319,19318172523880,127,-4850958402072,415,7,1,3039963067487,0,2,287,19361113423932,159,-4244588601813,447,8,1,3033689166906,0,3,415,50191204648,319,22126986770208] ++ ([191,-4850958402072,479,8,1,625191502002,0,3,415,19318172523880,351,22126986770208,223,-4850958402072,511,9,1,618917601421,0,4,479,56465105229,447,21732944089365,383,24892860116484,255,-5457328202331,815,7,1,4860038443204,0,1,303,4332423209947,831,8,1,5180644911761,0,2,815,-2564851748456,319,4951340811368,895,9] ++ [1,2765873346276,0,2,831,21732944089365,383,5570258412789,959,9,1,2414771565485,0,2,831,24892860116484,447,5570258412789,1023,10,1,0,0,3,959,24147715654850,895,27658733462760,511,6189176014210]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,815,831,895,959,1023],41,1023,-23769360162221,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2307796486143,0,15106035264720,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,815,831,895,959,1023]⟩] [⟨1,2301522585562,0,15099761364139,[(0, 6273900581)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,815,831,895,959,1023]⟩]) (HAppend.hAppend [⟨2,2301522585562,0,15099761364139,[(0, 6273900581)],[2,3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,815,831,895,959,1023]⟩] [⟨3,2295248684981,0,15087213562977,[(2, 12547801162),(1, 12547801162)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,815,831,895,959,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2295248684981,0,15087213562977,[(1, 12547801162)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,815,831,895,959,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2288974784400,0,15068391861234,[(5, 18821701743),(3, 18821701743)],[7,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,815,831,895,959,1023]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,2295248684981,0,22336927969348,[(1, 12547801162)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,815,831,895,959,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2288974784400,0,22318106267605,[(9, 18821701743),(3, 18821701743)],[11,15,31,43,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,815,831,895,959,1023]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2288974784400,0,22318106267605,[(9, 18821701743),(5, 18821701743)],[13,15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,815,831,895,959,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4878860144947,0,32677647709793,[(13, -10359541442188),(11, -10359541442188),(7, -10359541442188)],[15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,815,831,895,959,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,2446141068388,0,15697056997186,[(7, -628665135952)],[23,31,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,5199466613504,0,34280680052578,[(23, -13766627725580),(15, -1603032342785)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,2288974784400,0,17313449341569,[(3, 18821701743)],[35,39,43,47,55,63,119,127,191,255,303,319,383,447,511,815,831,895,959,1023]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,2282700883819,0,17288353739245,[(35, 25095602324),(7, 25095602324)],[39,47,55,63,119,127,191,255,303,319,383,447,511,815,831,895,959,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,2282700883819,0,24538068145614,[(35, 25095602324),(11, 25095602324)],[43,47,63,127,191,255,303,319,383,447,511,815,831,895,959,1023]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨15,4872586244366,0,37487494948349,[(43, -12949426802735),(39, -12949426802735),(15, 31369502905)],[47,63,127,191,255,303,319,383,447,511,815,831,895,959,1023]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,2439867167807,0,18074185159185,[(39, -785831419940),(23, 31369502905)],[55,63,119,127,191,255,319,383,447,511,831,895,959,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨17,5193192712923,0,39411133759691,[(55, -16519953270696),(47, -1923638811342),(31, 37643403486)],[63,127,191,255,319,383,447,511,831,895,959,1023]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨18,31369502903,0,3623199169761,[(23, 12073857827425)],[87,95,119,127,223,255,351,383,479,511,895,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,2784695048019,0,20143152440459,[(87, -16519953270696),(31, 14488629392910)],[95,127,223,255,351,383,479,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨20,25095602322,0,3585555766275,[(87, 37643403486),(55, 14488629392910)],[119,127,255,383,511,895,1023]⟩] (List.replicate 7 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,2778421147438,0,22858834582087,[(119, -19273278815812),(95, 43917304067),(63, 16903400958395)],[127,255,383,511,895,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨22,2433593267228,0,17685439974922,[(31, 16595240077656)],[159,191,223,255,415,447,479,511,959,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,2427319366647,0,20050020335759,[(159, 43917304067),(63, 19361113423932)],[191,255,447,511,959,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨24,18821701743,0,782039016527,[(159, 16903400958395),(95, 19361113423932)],[223,255,479,511,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,12547801162,0,731847811879,[(223, 50191204648),(191, 19318172523880),(127, 22126986770208)],[255,511,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,5485229945206,0,43001288255909,[(15, -3031849001295)],[271,287,303,319,351,383,415,447,479,511,815,831,895,959,1023]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨27,5805836413763,0,44924927067251,[(271, -1923638811342),(31, -3638218801554)],[287,319,351,383,415,447,479,511,831,895,959,1023]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨28,5478956044625,0,47804861593884,[(271, 37643403486),(47, -3638218801554)],[303,319,383,447,511,815,831,895,959,1023]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨29,5799562513182,0,50049106873783,[(303, -2244245279899),(287, 43917304067),(63, -4244588601813)],[319,383,447,511,831,895,959,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,3391064848278,0,28372627889647,[(287, 16903400958395),(95, -4244588601813)],[351,383,479,511,895,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,3384790947697,0,31082036130694,[(351, 50191204648),(319, 19318172523880),(127, -4850958402072)],[383,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨32,3039963067487,0,25563813643319,[(287, 19361113423932),(159, -4244588601813)],[415,447,479,511,959,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨33,3033689166906,0,27922120103575,[(415, 50191204648),(319, 22126986770208),(191, -4850958402072)],[447,511,959,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨34,625191502002,0,6245641119439,[(415, 19318172523880),(351, 22126986770208),(223, -4850958402072)],[479,511,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨35,618917601421,0,6189176014210,[(479, 56465105229),(447, 21732944089365),(383, 24892860116484),(255, -5457328202331)],[511,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 303 (default : Site)) [⟨36,4860038443204,0,46475724022878,[(303, 4332423209947)],[815,831,895,959,1023]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨37,5180644911761,0,49040575771334,[(815, -2564851748456),(319, 4951340811368)],[831,895,959,1023]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨38,2765873346276,0,27658733462760,[(831, 21732944089365),(383, 5570258412789)],[895,1023]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨39,2414771565485,0,24147715654850,[(831, 24892860116484),(447, 5570258412789)],[959,1023]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨40,0,0,0,[(959, 24147715654850),(895, 27658733462760),(511, 6189176014210)],[1023]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,815,831,895,959]⟩
def initial : Sparse.Cells := [(40, 1113, 8230451323937357),(39, 268, -3674190987339439),(38, 285, -4916564322399389),(37, 108, -3918146416133691),(36, 26, -888568234534810),(35, 560, -999058766667815),(34, 88, -365028769011489),(33, 160, -3335714809832260),(32, 30, -648546760057523),(31, 177, -4331511606980771),(30, 33, -817569212254245),(29, 82, -3368901982671201),(28, 26, -1001211237993432),(27, 19, -752329728136039),(26, 8, -296984857617744),(25, 135, -118340497704830),(24, 25, -87374575781185),(23, 48, -901338715100576),(22, 11, -217387712356249),(21, 62, -1430027447838405),(20, 11, -116286906905149),(19, 14, -326979861902329),(18, 3, -36859572201786),(17, 37, -1400795289774548),(16, 8, -195449300057101),(15, 18, -639039589175604),(14, 5, -118533105782055),(13, 5, -118533105782055),(12, 2, -47463433517470),(11, 11, -399935353210465),(10, 3, -73081145684061),(9, 8, -272730065607384),(8, 2, -47463433517470),(7, 3, -71195150276205),(6, 1, -23750538460478),(5, 3, -71195150276205),(4, 1, -23750538460478),(3, 2, -47501076920956),(2, 1, -23763086261640),(1, 1, -23763086261640),(0, 1, -23769360162221)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,63,[]⟩]
def batchB001 : List Choice := [⟨3,51,[]⟩]
def batchB002 : List Choice := [⟨5,45,[]⟩,⟨7,34,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩]
def batchB008 : List Choice := [⟨23,20,[]⟩,⟨31,0,[]⟩,⟨35,13,[]⟩,⟨39,8,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,4,[]⟩,⟨63,0,[]⟩,⟨87,14,[]⟩,⟨95,4,[]⟩,⟨119,1,[]⟩,⟨127,0,[]⟩,⟨159,4,[]⟩,⟨191,0,[]⟩,⟨223,4,[]⟩,⟨255,1,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩]
def batchB031 : List Choice := [⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩,⟨815,0,[]⟩,⟨831,0,[]⟩,⟨895,0,[]⟩,⟨959,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB008 batchB031)))⟩
end NOTTKernel.R04754

namespace NOTTKernel.R04754
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04754

namespace NOTTKernel.R04754
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04754

namespace NOTTKernel.R04754
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04754

namespace NOTTKernel.R04754
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04754

namespace NOTTKernel.R04754
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04754

namespace NOTTKernel.R04754
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04754

namespace NOTTKernel.R04754
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04754

namespace NOTTKernel.R04754
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB031 : batchB031.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04754

namespace NOTTKernel.R04754
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB008 passB031)))
end NOTTKernel.R04754

namespace NOTTKernel.R04754
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,23,31,15,303],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04754
