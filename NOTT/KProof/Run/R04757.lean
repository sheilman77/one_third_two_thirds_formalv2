import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04757
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,23,31,15,383],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10045485174561,[],[[228831469161700000,4,6,7],[38558426541920000,7,7,8],[22928632090730000000,1,9],[1567527962575000000000,5,8,9],[45485174560000000,1,0],[45485174560000000,1,1],[45485174560000000,1,2],[45485174560000000,1,3],[45485174560000000,1,4],[45485174560000000,1,5],[45485174560000000,1,6],[45485174560000000,1,7],[45485174560000000,1,8]]⟩
def wire : List Int := ((([10,2,-24132783640483,38,0,0,0,2333799866175,0,0,1,1,0,2329251348719,0,1,0,4548517456,2,1,1,2329251348719,0,1,0,4548517456,3,2,1,2324702831263,0,2,2,9097034912,1,9097034912,5,2,1,2324702831263,0,1,1,9097034912,7,3,1,2320154313807] ++ [0,2,5,13645552368,3,13645552368,9,2,1,2324702831263,0,1,1,9097034912,11,3,1,2320154313807,0,2,9,13645552368,3,13645552368,13,3,1,2320154313807,0,2,9,13645552368,5,13645552368,15,4,1,4841503450626,0,3,13,-10085396547276,11,-10085396547276,7,-10085396547276,23,4]) ++ ([1,2482195105901,0,1,7,-648163168376,31,5,1,5170133552270,0,2,23,-13439692231845,15,-1643150508220,35,3,1,2320154313807,0,1,3,13645552368,39,4,1,2315605796351,0,2,35,18194069824,7,18194069824,43,4,1,2315605796351,0,2,35,18194069824,11,18194069824,47,5,1,4836954933170] ++ [0,3,43,-12606745684095,39,-12606745684095,15,22742587280,55,5,1,2477646588445,0,2,39,-810203960470,23,22742587280,63,6,1,5165585034814,0,3,55,-16127630678214,47,-1971780609864,31,27291104736,87,5,1,22742587279,0,1,23,12297262593110,95,6,1,2710681033648,0,2,87,-16127630678214,31,14756715111732])) ++ (([119,6,1,18194069823,0,2,87,27291104736,55,14756715111732,127,7,1,2706132516192,0,3,119,-18815569124583,95,31839622192,63,17216167630354,159,6,1,2473098070990,0,1,31,16182212887680,191,7,1,2468549553534,0,2,159,31839622192,63,18879248368960,223,7,1,13645552368,0,2,159,17216167630354] ++ [95,18879248368960,255,8,1,9097034912,0,3,223,36388139648,191,19675620148976,127,21576283850240,271,5,1,5557741662212,0,1,15,-3581191057930,287,6,1,5886371763856,0,2,271,-1971780609864,31,-4297429269516,303,6,1,5553193144756,0,2,271,27291104736,47,-4297429269516,319,7,1,5881823246400,0,3]) ++ ([303,-2300410711508,287,31839622192,63,-5013667481102,351,7,1,3426919245234,0,2,287,17216167630354,95,-5013667481102,383,8,1,3422370727778,0,3,351,36388139648,319,19675620148976,127,-5729905692688,415,7,1,3189336282576,0,2,287,18879248368960,159,-5013667481102,447,8,1,3184787765120,0,3,415,36388139648,319,21576283850240] ++ [191,-5729905692688,479,8,1,729883763954,0,3,415,19675620148976,351,21576283850240,223,-5729905692688,511,9,1,725335246498,0,4,479,40936657104,447,22135072667598,383,24273319331520,255,-6446143904274,895,9,1,2697035481280,0,1,383,6528017218482,1023,10,1,0,0,2,895,26970354812800,511,7253352464980])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,895,1023],38,1023,-24132783640483,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2333799866175,0,15271604920569,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,895,1023]⟩] [⟨1,2329251348719,0,15267056403113,[(0, 4548517456)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,895,1023]⟩]) (HAppend.hAppend [⟨2,2329251348719,0,15267056403113,[(0, 4548517456)],[2,3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,895,1023]⟩] [⟨3,2324702831263,0,15257959368201,[(2, 9097034912),(1, 9097034912)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,895,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2324702831263,0,15257959368201,[(1, 9097034912)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2320154313807,0,15244313815833,[(5, 13645552368),(3, 13645552368)],[7,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,895,1023]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,2324702831263,0,22527075715260,[(1, 9097034912)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,895,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2320154313807,0,22513430162892,[(9, 13645552368),(3, 13645552368)],[11,15,31,43,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,895,1023]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,2320154313807,0,22513430162892,[(9, 13645552368),(5, 13645552368)],[13,15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,895,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,4841503450626,0,32598826710168,[(13, -10085396547276),(11, -10085396547276),(7, -10085396547276)],[15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,895,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2482195105901,0,15892476984209,[(7, -648163168376)],[23,31,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511,895,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,5170133552270,0,34241977218388,[(23, -13439692231845),(15, -1643150508220)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,2320154313807,0,17532628507449,[(3, 13645552368)],[35,39,43,47,55,63,119,127,191,255,303,319,383,447,511,895,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,2315605796351,0,17514434437625,[(35, 18194069824),(7, 18194069824)],[39,47,55,63,119,127,191,255,303,319,383,447,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,2315605796351,0,24783550784683,[(35, 18194069824),(11, 18194069824)],[43,47,63,127,191,255,303,319,383,447,511,895,1023]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,4836954933170,0,37390296468778,[(43, -12606745684095),(39, -12606745684095),(15, 22742587280)],[47,63,127,191,255,303,319,383,447,511,895,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,2477646588445,0,18324638398095,[(39, -810203960470),(23, 22742587280)],[55,63,119,127,191,255,319,383,447,511,895,1023]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,5165585034814,0,39362077078642,[(55, -16127630678214),(47, -1971780609864),(31, 27291104736)],[63,127,191,255,319,383,447,511,895,1023]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨18,22742587279,0,3595214391099,[(23, 12297262593110)],[87,95,119,127,223,255,351,383,479,511,895,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,2710681033648,0,19722845069314,[(87, -16127630678214),(31, 14756715111732)],[95,127,223,255,351,383,479,511,895,1023]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨20,18194069823,0,3567923286363,[(87, 27291104736),(55, 14756715111732)],[119,127,255,383,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,2706132516192,0,22383492410946,[(119, -18815569124583),(95, 31839622192),(63, 17216167630354)],[127,255,383,511,895,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,2473098070990,0,18059764330708,[(31, 16182212887680)],[159,191,223,255,415,447,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,2468549553534,0,20482828709682,[(159, 31839622192),(63, 18879248368960)],[191,255,447,511,1023]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,13645552368,0,843596700354,[(159, 17216167630354),(95, 18879248368960)],[223,255,479,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨25,9097034912,0,807208560706,[(223, 36388139648),(191, 19675620148976),(127, 21576283850240)],[255,511,1023]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨26,5557741662212,0,43877377030156,[(15, -3581191057930)],[271,287,303,319,351,383,415,447,479,511,895,1023]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨27,5886371763856,0,45849157640020,[(271, -1971780609864),(31, -4297429269516)],[287,319,351,383,415,447,479,511,895,1023]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,5553193144756,0,48664298271310,[(271, 27291104736),(47, -4297429269516)],[303,319,383,447,511,895,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,5881823246400,0,50964708982818,[(303, -2300410711508),(287, 31839622192),(63, -5013667481102)],[319,383,447,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,3426919245234,0,28870572972324,[(287, 17216167630354),(95, -5013667481102)],[351,383,479,511,895,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,3422370727778,0,31526671796500,[(351, 36388139648),(319, 19675620148976),(127, -5729905692688)],[383,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨32,3189336282576,0,26969909271060,[(287, 18879248368960),(159, -5013667481102)],[415,447,479,511,1023]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨33,3184787765120,0,29388425132578,[(415, 36388139648),(319, 21576283850240),(191, -5729905692688)],[447,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨34,729883763954,0,7294289122084,[(415, 19675620148976),(351, 21576283850240),(223, -5729905692688)],[479,511,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨35,725335246498,0,7253352464980,[(479, 40936657104),(447, 22135072667598),(383, 24273319331520),(255, -6446143904274)],[511,1023]⟩] (List.replicate 383 (default : Site))) (HAppend.hAppend [⟨36,2697035481280,0,26970354812800,[(383, 6528017218482)],[895,1023]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨37,0,0,0,[(895, 26970354812800),(511, 7253352464980)],[1023]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,895]⟩
def initial : Sparse.Cells := [(37, 737, 3942131016386892),(36, 177, -3271201127085548),(35, 560, -1622298038781960),(34, 88, -455610238649060),(33, 160, -3554868040251760),(32, 30, -686167610564310),(31, 177, -4426660174756862),(30, 33, -834239693944239),(29, 82, -3435215163332176),(28, 26, -1019597652607148),(27, 19, -766474968509060),(26, 8, -302176641127624),(25, 135, -156521732367160),(24, 25, -94241263350511),(23, 48, -928796713015370),(22, 11, -223248018773368),(21, 62, -1416552825358207),(20, 11, -117913836607469),(19, 14, -324680565676477),(18, 3, -37369179333039),(17, 37, -1404431119737634),(16, 8, -198680251482494),(15, 18, -640285613466124),(14, 5, -120436492329615),(13, 5, -120436492329615),(12, 2, -48210985071494),(11, 11, -401252360537848),(10, 3, -74260967112369),(9, 8, -273527112664184),(8, 2, -48210985071494),(7, 3, -72316477607241),(6, 1, -24119138088115),(5, 3, -72316477607241),(4, 1, -24119138088115),(3, 2, -48238276176230),(2, 1, -24128235123027),(1, 1, -24128235123027),(0, 1, -24132783640483)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,63,[]⟩]
def batchB001 : List Choice := [⟨3,51,[]⟩]
def batchB002 : List Choice := [⟨5,45,[]⟩,⟨7,34,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩]
def batchB008 : List Choice := [⟨23,20,[]⟩,⟨31,6,[]⟩,⟨35,13,[]⟩,⟨39,8,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,4,[]⟩,⟨63,0,[]⟩,⟨87,14,[]⟩,⟨95,4,[]⟩,⟨119,1,[]⟩,⟨127,0,[]⟩,⟨159,4,[]⟩,⟨191,0,[]⟩,⟨223,4,[]⟩,⟨255,1,[]⟩,⟨271,0,[]⟩]
def batchB025 : List Choice := [⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩,⟨895,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB008 batchB025)))⟩
end NOTTKernel.R04757

namespace NOTTKernel.R04757
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04757

namespace NOTTKernel.R04757
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04757

namespace NOTTKernel.R04757
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04757

namespace NOTTKernel.R04757
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04757

namespace NOTTKernel.R04757
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04757

namespace NOTTKernel.R04757
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04757

namespace NOTTKernel.R04757
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04757

namespace NOTTKernel.R04757
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB025 : batchB025.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04757

namespace NOTTKernel.R04757
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB008 passB025)))
end NOTTKernel.R04757

namespace NOTTKernel.R04757
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,23,31,15,383],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04757
