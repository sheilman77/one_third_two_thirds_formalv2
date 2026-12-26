import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04722
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,23,31,13,351],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10052994298010,[],[[62322224373800000,4,6,7],[41019951480250000,7,7,8],[23626524423190000000,1,9],[1744642135507000000000,5,8,9],[1172787460212000,13,5,7,8],[52994298010000000,1,0],[52994298010000000,1,1],[52994298010000000,1,2],[52994298010000000,1,3],[52994298010000000,1,4],[52994298010000000,1,5],[52994298010000000,1,6],[52994298010000000,1,7],[52994298010000000,1,8]]⟩
def wire : List Int := ((([10,2,-23933734534247,41,0,0,0,2410347310525,0,0,1,1,0,2405047880724,0,1,0,5299429801,2,1,1,2405047880724,0,1,0,5299429801,3,2,1,2399748450923,0,2,2,10598859602,1,10598859602,5,2,1,2399748450923,0,1,1,10598859602,7,3,1,2394449021122] ++ [0,2,5,15898289403,3,15898289403,9,2,1,2399748450923,0,1,1,10598859602,11,3,1,2394449021122,0,2,9,15898289403,3,15898289403,13,3,1,5158642050671,0,2,9,-8276680799244,5,-8276680799244,15,4,1,5153342620870,0,3,13,21197719204,11,-11035574398992,7,-11035574398992,23,4]) ++ ([1,2434520170666,0,1,7,-160284598176,31,5,1,5238784349759,0,2,23,-14021320895465,15,-427208644445,35,3,1,1221661560910,0,1,3,3534260670039,39,4,1,1216362131109,0,2,35,21197719204,7,4712347560052,43,4,1,1216362131109,0,2,35,21197719204,11,4712347560052,47,5,1,3975255730857] ++ [0,3,43,-13794467998740,39,-13794467998740,15,5890434450065,55,5,1,1256433280653,0,2,39,-200355747720,23,5890434450065,63,6,1,4060697459746,0,3,55,-16825585074558,47,-512650373334,31,7068521340078,87,5,1,1760627917783,0,1,23,3369461264415,95,6,1,4564892096876,0,2,87,-16825585074558,31,4043353517298])) ++ (([119,6,1,582541027770,0,2,87,7068521340078,55,4043353517298,127,7,1,3386805206863,0,3,119,-19629849253651,95,8246608230091,63,4717245770181,159,6,1,1862578002498,0,1,31,20257238083566,191,7,1,684491112485,0,2,159,8246608230091,63,23633444430827,223,7,1,1188685749615,0,2,159,4717245770181] ++ [95,23633444430827,255,8,1,10598859602,0,3,223,9424695120104,191,5391138023064,127,27009650778088,269,4,1,5766053497881,0,1,13,-2429645788840,271,5,1,5760754068080,0,2,269,26497149005,15,-3037057236050,287,6,1,5846195796969,0,2,271,-512650373334,31,-3644468683260,303,6,1,4582667178067,0,2]) ++ ([271,7068521340078,47,-3644468683260,319,7,1,4668108906956,0,3,303,-598092102223,287,8246608230091,63,-4251880130470,351,7,1,5172303544086,0,2,287,4717245770181,95,-4251880130470,383,8,1,3994216654073,0,3,351,9424695120104,319,5391138023064,127,-4859291577680,415,7,1,2469989449708,0,2,287,23633444430827,159,-4251880130470] ++ ([447,8,1,1291902559695,0,3,415,9424695120104,319,27009650778088,191,-4859291577680,479,8,1,1796097196825,0,3,415,5391138023064,351,27009650778088,223,-4859291577680,511,9,1,618010306812,0,4,479,10602782010117,447,6065030275947,383,30385857125349,255,-5466703024890,863,8,1,4554293237274,0,1,351,4944082454496,895,9] ++ [1,3376206347261,0,2,863,10602782010117,383,5562092761308,991,9,1,1178086890013,0,2,863,30385857125349,479,5562092761308,1023,10,1,0,0,3,991,11780868900130,895,33762063472610,511,6180103068120]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,863,895,991,1023],41,1023,-23933734534247,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2410347310525,0,15507556015891,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,863,895,991,1023]⟩] [⟨1,2405047880724,0,15502256586090,[(0, 5299429801)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,863,895,991,1023]⟩]) (HAppend.hAppend [⟨2,2405047880724,0,15502256586090,[(0, 5299429801)],[2,3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,863,895,991,1023]⟩] [⟨3,2399748450923,0,15491657726488,[(2, 10598859602),(1, 10598859602)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,863,895,991,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2399748450923,0,16664445186700,[(1, 10598859602)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,863,895,991,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2394449021122,0,16648546897297,[(5, 15898289403),(3, 15898289403)],[7,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,863,895,991,1023]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,2399748450923,0,20159109974502,[(1, 10598859602)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,863,895,991,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2394449021122,0,20143211685099,[(9, 15898289403),(3, 15898289403)],[11,15,31,43,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,863,895,991,1023]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,5158642050671,0,34202373454710,[(9, -8276680799244),(5, -8276680799244)],[13,15,31,47,63,95,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,863,895,991,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,5153342620870,0,34181175735506,[(13, 21197719204),(11, -11035574398992),(7, -11035574398992)],[15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,863,895,991,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,2434520170666,0,18026989535030,[(7, -160284598176)],[23,31,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511,863,895,991,1023]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,5238784349759,0,34608384379951,[(23, -14021320895465),(15, -427208644445)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,863,895,991,1023]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,1221661560910,0,11957397056449,[(3, 3534260670039)],[35,39,43,47,55,63,119,127,191,255,303,319,383,447,511,895,1023]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,1216362131109,0,11936199337245,[(35, 21197719204),(7, 4712347560052)],[39,47,55,63,119,127,191,255,303,319,383,447,511,895,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,1216362131109,0,15430864125047,[(35, 21197719204),(11, 4712347560052)],[43,47,63,127,191,255,303,319,383,447,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨15,3975255730857,0,29225332123787,[(43, -13794467998740),(39, -13794467998740),(15, 5890434450065)],[47,63,127,191,255,303,319,383,447,511,895,1023]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,1256433280653,0,12136555084965,[(39, -200355747720),(23, 5890434450065)],[55,63,119,127,191,255,319,383,447,511,895,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨17,4060697459746,0,29737982497121,[(55, -16825585074558),(47, -512650373334),(31, 7068521340078)],[63,127,191,255,319,383,447,511,895,1023]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨18,1760627917783,0,15161722907745,[(23, 3369461264415)],[87,95,119,127,223,255,351,383,479,511,863,895,991,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,4564892096876,0,33771539594161,[(87, -16825585074558),(31, 4043353517298)],[95,127,223,255,351,383,479,511,863,895,991,1023]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨20,582541027770,0,8093201567667,[(87, 7068521340078),(55, 4043353517298)],[119,127,255,383,511,895,1023]⟩] (List.replicate 7 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,3386805206863,0,27723050821318,[(119, -19629849253651),(95, 8246608230091),(63, 4717245770181)],[127,255,383,511,895,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨22,1862578002498,0,14351146296385,[(31, 20257238083566)],[159,191,223,255,415,447,479,511,991,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,684491112485,0,6104538066294,[(159, 8246608230091),(63, 23633444430827)],[191,255,447,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨24,1188685749615,0,10138095163334,[(159, 4717245770181),(95, 23633444430827)],[223,255,479,511,991,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,10598859602,0,713400043230,[(223, 9424695120104),(191, 5391138023064),(127, 27009650778088)],[255,511,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨26,5766053497881,0,44817119670669,[(13, -2429645788840)],[269,271,287,303,319,351,383,415,447,479,511,863,895,991,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨27,5760754068080,0,44790622521664,[(269, 26497149005),(15, -3037057236050)],[271,287,303,319,351,383,415,447,479,511,863,895,991,1023]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨28,5846195796969,0,45303272894998,[(271, -512650373334),(31, -3644468683260)],[287,319,351,383,415,447,479,511,863,895,991,1023]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨29,4582667178067,0,38656692019932,[(271, 7068521340078),(47, -3644468683260)],[303,319,383,447,511,895,1023]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,4668108906956,0,39254784122155,[(303, -598092102223),(287, 8246608230091),(63, -4251880130470)],[319,383,447,511,895,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,5172303544086,0,43792535856325,[(287, 4717245770181),(95, -4251880130470)],[351,383,479,511,863,895,991,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨32,3994216654073,0,36565960193469,[(351, 9424695120104),(319, 5391138023064),(127, -4859291577680)],[383,511,895,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨33,2469989449708,0,21669828464171,[(287, 23633444430827),(159, -4251880130470)],[415,447,479,511,991,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨34,1291902559695,0,12245133344067,[(415, 9424695120104),(319, 27009650778088),(191, -4859291577680)],[447,511,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨35,1796097196825,0,16782885078237,[(415, 5391138023064),(351, 27009650778088),(223, -4859291577680)],[479,511,991,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨36,618010306812,0,6180103068120,[(479, 10602782010117),(447, 6065030275947),(383, 30385857125349),(255, -5466703024890)],[511,1023]⟩]) (HAppend.hAppend (List.replicate 351 (default : Site)) (HAppend.hAppend [⟨37,4554293237274,0,42166726025479,[(351, 4944082454496)],[863,895,991,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨38,3376206347261,0,33762063472610,[(863, 10602782010117),(383, 5562092761308)],[895,1023]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨39,1178086890013,0,11780868900130,[(863, 30385857125349),(479, 5562092761308)],[991,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨40,0,0,0,[(991, 11780868900130),(895, 33762063472610),(511, 6180103068120)],[1023]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,863,895,991]⟩
def initial : Sparse.Cells := [(40, 921, 5791939064099733),(39, 127, -473739215769119),(38, 218, -5017549950070049),(37, 35, -1051458610986577),(36, 576, -1132811324643709),(35, 92, -997498138210093),(34, 166, -1410867810992824),(33, 32, -523597915308733),(32, 183, -5355051684756931),(31, 35, -1224501496893937),(30, 86, -2901874546066602),(29, 28, -923758695888496),(28, 21, -804319173560984),(27, 10, -367463502032612),(26, 2, -69248325665856),(25, 135, -174251607000544),(24, 25, -245770630536551),(23, 48, -376569564647745),(22, 11, -168810393359946),(21, 62, -1720901763167376),(20, 11, -162336561655613),(19, 14, -459718162680174),(18, 3, -62078283867606),(17, 37, -1172909305759399),(16, 8, -153810669946625),(15, 18, -561379970957984),(14, 5, -98293526897369),(13, 5, -98293526897369),(12, 2, -40767151149610),(11, 11, -391640012279172),(10, 3, -72186667660851),(9, 8, -273971712776366),(8, 2, -64389034088176),(7, 3, -71705813866323),(6, 1, -23917836244844),(5, 3, -71705813866323),(4, 1, -23917836244844),(3, 2, -47835672489688),(2, 1, -23928435104446),(1, 1, -23928435104446),(0, 1, -23933734534247)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,66,[]⟩]
def batchB001 : List Choice := [⟨3,37,[]⟩,⟨5,29,[]⟩,⟨7,21,[]⟩,⟨9,3,[]⟩]
def batchB005 : List Choice := [⟨11,2,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,10,[]⟩,⟨31,0,[]⟩,⟨35,26,[]⟩,⟨39,11,[]⟩,⟨43,1,[]⟩,⟨47,0,[]⟩,⟨55,6,[]⟩,⟨63,0,[]⟩,⟨87,2,[]⟩,⟨95,0,[]⟩,⟨119,1,[]⟩,⟨127,0,[]⟩,⟨159,4,[]⟩,⟨191,4,[]⟩,⟨223,2,[]⟩,⟨255,1,[]⟩,⟨269,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def batchB031 : List Choice := [⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩,⟨863,0,[]⟩,⟨895,0,[]⟩,⟨991,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB005 batchB031))⟩
end NOTTKernel.R04722

namespace NOTTKernel.R04722
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04722

namespace NOTTKernel.R04722
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04722

namespace NOTTKernel.R04722
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04722

namespace NOTTKernel.R04722
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04722

namespace NOTTKernel.R04722
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04722

namespace NOTTKernel.R04722
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04722

namespace NOTTKernel.R04722
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB031 : batchB031.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04722

namespace NOTTKernel.R04722
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB005 passB031))
end NOTTKernel.R04722

namespace NOTTKernel.R04722
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,23,31,13,351],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04722
