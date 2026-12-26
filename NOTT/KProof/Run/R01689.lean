import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01689
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,11,159],5)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10015180190146,[],[[9696916136600000,0,6,7],[94010205455700000,4,3,4],[190033462113400000,4,5,6],[366602344300200000,4,6,7],[26585105752290000000,1,8],[739746832506000000000,5,7,8],[16866877940000000,1,0],[16866877940000000,1,1],[16866877940000000,1,2],[16866877940000000,1,3],[16866877940000000,1,4],[16866877940000000,1,5],[16866877940000000,1,6],[16866877940000000,1,7]]⟩
def wire : List Int := (([9,5,-25123237762159,31,0,0,0,2672004077576,0,0,1,1,0,2738756819354,0,1,0,-66752741778,2,1,0,2670317389782,0,1,0,1686687794,3,2,0,2737070131560,0,2,2,-133505483556,1,3373375588,5,2,1,2737070131560,0,1,1,3373375588,7,3,1,2942167233757] ++ ([0,2,5,-615291306591,3,-615291306591,9,2,1,1728528647432,0,1,1,2020456343844,11,3,1,2733475298795,0,2,9,-3014839954089,3,10784498295,13,3,1,1726841959638,0,2,9,5060063382,5,3030684515766,15,4,1,2938572400992,0,3,13,-4846921765416,11,-820388408788,7,14379331060,23,4] ++ [1,4217374038019,0,1,7,-5100827217048,31,5,1,4213779205254,0,2,23,17974163825,15,-6376034021310,39,4,1,901801564411,0,1,7,8161462677384,47,5,1,898206731646,0,2,39,17974163825,15,10201828346730,55,5,1,2177008368673,0,2,39,-6376034021310,23,10201828346730,63,6,1,2173413535908])) ++ (([0,3,55,21568996590,47,-7651240825572,31,12242194016076,87,5,1,2044767661288,0,1,23,10863031883655,95,6,1,2041172828523,0,2,87,21568996590,31,13035638260386,119,6,1,4401991942,0,2,87,12242194016076,55,13035638260386,127,7,1,807159177,0,3,119,25163829355,95,14282559685422,63,15208244637117] ++ [139,4,1,4651431882341,0,1,11,-7574857172818,143,5,1,4856528984538,0,2,139,-1025485510985,15,-9492813756364,159,6,1,6131735788800,0,2,143,-7651240825572,31,-11410770339910,175,6,1,2816163315192,0,2,143,12242194016076,47,-11410770339910,191,7,1,4091370119454,0,3,175,-8926447629834,159,14282559685422]) ++ ([63,-13328726923456,223,7,1,3959129412069,0,2,159,15208244637117,95,-13425696084822,255,8,1,1918763742723,0,3,223,16322925354768,191,17380851013848,127,-15343652668368,415,7,1,4212972046077,0,1,159,13431346199061,447,8,1,2172606376731,0,2,415,16322925354768,191,15350109941784,479,8,1,2040365669346,0,2] ++ [415,17380851013848,223,15350109941784,511,9,1,0,0,3,479,18363291024114,447,19553457390579,255,17268873684507])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,415,447,479,511],31,511,-25123237762159,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2672004077576,0,16024341659601,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,415,447,479,511]⟩] (HAppend.hAppend [⟨1,2738756819354,0,16159533830951,[(0, -66752741778)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,415,447,479,511]⟩] [⟨2,2670317389782,0,16022654971807,[(0, 1686687794)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2737070131560,0,16156160455363,[(2, -133505483556),(1, 3373375588)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2737070131560,0,16156160455363,[(1, 3373375588)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,2942167233757,0,16771451761954,[(5, -615291306591),(3, -615291306591)],[7,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1728528647432,0,14842191472380,[(1, 2020456343844)],[9,11,13,15,31,47,63,95,127,139,143,159,175,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2733475298795,0,18863664765626,[(9, -3014839954089),(3, 10784498295)],[11,15,31,47,63,95,127,139,143,159,175,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1726841959638,0,14837131408998,[(9, 5060063382),(5, 3030684515766)],[13,15,31,47,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,2938572400992,0,19684053174414,[(13, -4846921765416),(11, -820388408788),(7, 14379331060)],[15,31,47,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,4217374038019,0,25055610745225,[(7, -5100827217048)],[23,31,55,63,87,95,119,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,4213779205254,0,29243418961947,[(23, 17974163825),(15, -6376034021310)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,901801564411,0,8609989084570,[(7, 8161462677384)],[39,47,55,63,119,127,175,191,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,898206731646,0,9482224827684,[(39, 17974163825),(15, 10201828346730)],[47,63,127,175,191,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,2177008368673,0,14986023105880,[(39, -6376034021310),(23, 10201828346730)],[55,63,119,127,191,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,2173413535908,0,17133465653256,[(55, 21568996590),(47, -7651240825572),(31, 12242194016076)],[63,127,191,255,447,511]⟩] (List.replicate 23 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,2044767661288,0,14192578861570,[(23, 10863031883655)],[87,95,119,127,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,2041172828523,0,16207780701561,[(87, 21568996590),(31, 13035638260386)],[95,127,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨18,4401991942,0,1950384845494,[(87, 12242194016076),(55, 13035638260386)],[119,127,255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,807159177,0,1925221016139,[(119, 25163829355),(95, 14282559685422),(63, 15208244637117)],[127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨20,4651431882341,0,36939985573612,[(11, -7574857172818)],[139,143,159,175,191,223,255,415,447,479,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,4856528984538,0,37965471084597,[(139, -1025485510985),(15, -9492813756364)],[143,159,175,191,223,255,415,447,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨22,6131735788800,0,48800043676392,[(143, -7651240825572),(31, -11410770339910)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,2816163315192,0,25723277068521,[(143, 12242194016076),(47, -11410770339910)],[175,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,4091370119454,0,34649724698355,[(175, -8926447629834),(159, 14282559685422),(63, -13328726923456)],[191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,3959129412069,0,33591799039275,[(159, 15208244637117),(95, -13425696084822)],[223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,1918763742723,0,17268873684507,[(223, 16322925354768),(191, 17380851013848),(127, -15343652668368)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 159 (default : Site)) [⟨27,4212972046077,0,35744142037962,[(159, 13431346199061)],[415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,2172606376731,0,19553457390579,[(415, 16322925354768),(191, 15350109941784)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,2040365669346,0,18363291024114,[(415, 17380851013848),(223, 15350109941784)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,0,0,0,[(479, 18363291024114),(447, 19553457390579),(255, 17268873684507)],[511]⟩]))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,415,447,479]⟩
def initial : Sparse.Cells := [(30, 311, 487715194971997),(29, 58, -804444762167680),(28, 94, -1590412586758890),(27, 22, -659293361434812),(26, 159, -2766274246051084),(25, 36, -1080134080941748),(24, 72, -2395431498937422),(23, 22, -563545425928410),(22, 22, -954782977814154),(21, 11, -389858937917747),(20, 3, -99329050322316),(19, 51, -347228965853850),(18, 9, -79536179235543),(17, 14, -271972739956660),(16, 3, -60187550734571),(15, 28, -621733206561026),(14, 6, -134289040111516),(13, 11, -182832148448489),(12, 3, -52989776702240),(11, 11, -355241917076105),(10, 3, -92776646385536),(9, 8, -211510921011564),(8, 2, -45320406709294),(7, 3, -76604478803862),(6, 1, -23169534160093),(5, 3, -77474164734392),(4, 1, -25186617128349),(3, 2, -50441673686270),(2, 1, -25121551074365),(1, 1, -25189990503937),(0, 1, -25123237762159)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,69,[]⟩]
def batchB001 : List Choice := [⟨7,55,[]⟩,⟨9,25,[]⟩,⟨11,12,[]⟩]
def batchB004 : List Choice := [⟨13,15,[]⟩,⟨15,11,[]⟩,⟨23,28,[]⟩,⟨31,4,[]⟩,⟨39,27,[]⟩]
def batchB009 : List Choice := [⟨47,8,[]⟩,⟨55,14,[]⟩,⟨63,4,[]⟩,⟨87,12,[]⟩,⟨95,2,[]⟩,⟨119,5,[]⟩,⟨127,1,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB004 batchB009))⟩
end NOTTKernel.R01689

namespace NOTTKernel.R01689
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01689

namespace NOTTKernel.R01689
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01689

namespace NOTTKernel.R01689
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01689

namespace NOTTKernel.R01689
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01689

namespace NOTTKernel.R01689
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01689

namespace NOTTKernel.R01689
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01689

namespace NOTTKernel.R01689
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01689

namespace NOTTKernel.R01689
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB004 passB009))
end NOTTKernel.R01689

namespace NOTTKernel.R01689
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,11,159],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01689
