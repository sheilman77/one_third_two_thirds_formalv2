import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04794
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,23,31,23,415],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10040365668190,[],[[88920225704800000,3,3,4,3],[294287232185700000,4,6,7],[27375620862320000,7,7,8],[15860400724980000000,1,9],[1155558580553000000000,5,8,9],[692801248631000,13,5,7,8],[40365668190000000,1,0],[40365668190000000,1,1],[40365668190000000,1,2],[40365668190000000,1,3],[40365668190000000,1,4],[40365668190000000,1,5],[40365668190000000,1,6],[40365668190000000,1,7],[40365668190000000,1,8]]⟩
def wire : List Int := ((([10,2,-14853898162745,42,0,0,0,1622369173866,0,0,1,1,0,1701028416953,0,1,0,-78659243087,2,1,1,1618332607047,0,1,0,4036566819,3,2,1,1696991850134,0,2,2,-157318486174,1,8073133638,5,2,1,1696991850134,0,1,1,8073133638,7,3,1,1692955283315] ++ [0,2,5,12109700457,3,12109700457,9,2,1,725093783181,0,1,1,1951869267544,11,3,1,721057216362,0,2,9,12109700457,3,2927803901316,13,3,1,721057216362,0,2,9,12109700457,5,2927803901316,15,4,1,717020649543,0,3,13,16146267276,11,16146267276,7,3903738535088,23,4]) ++ ([1,4628341715662,0,1,7,-11741545729388,31,5,1,3866648186922,0,2,23,3808467643700,15,-15748137686895,35,3,1,1000154034684,0,1,3,2090513446350,39,4,1,996117467865,0,2,35,16146267276,7,2787351261800,43,4,1,24219400912,0,2,35,3903738535088,11,2787351261800,47,5,1,20182834093] ++ [0,3,43,20182834095,39,4879673168860,15,3484189077250,55,5,1,3931503900212,0,2,39,-14676932161735,23,3484189077250,63,6,1,3169810371472,0,3,55,4570161172440,47,-18897765224274,31,4181026892700,87,5,1,1467191721955,0,1,23,15805749968535,95,6,1,705498193215,0,2,87,4570161172440,31,18966899962242])) ++ (([119,6,1,770353906505,0,2,87,4181026892700,55,18966899962242,127,7,1,8660377765,0,3,119,5331854701180,95,4877864708150,63,22128049955949,159,6,1,3866060942795,0,1,31,3523464762,191,7,1,3169223127345,0,2,159,4877864708150,63,4110708889,223,7,1,704910949088,0,2,159,22128049955949] ++ [95,4110708889,255,8,1,8073133638,0,3,223,5574702523600,191,25289199949656,127,4697953016,279,5,1,5050750073969,0,1,23,-2112041791535,287,6,1,4289056545229,0,2,279,4570161172440,31,-2534450149842,311,6,1,4353912258519,0,2,279,4181026892700,55,-2534450149842,319,7,1,3592218729779,0,3]) ++ ([311,5331854701180,287,4877864708150,63,-2956858508149,343,6,1,1889600080262,0,2,279,18966899962242,87,-2534450149842,351,7,1,1127906551522,0,3,343,5331854701180,287,22128049955949,95,-2956858508149,375,7,1,1192762264812,0,3,343,4877864708150,311,22128049955949,119,-2956858508149,383,8,1,431068736072,0,4,375,6093548229920] ++ ([351,5574702523600,319,25289199949656,127,-3379266866456,415,7,1,4288469301102,0,2,287,4110708889,159,-2956858508149,447,8,1,3591631485652,0,3,415,5574702523600,319,4697953016,191,-3379266866456,479,8,1,1127319307395,0,3,415,25289199949656,351,4697953016,223,-3379266866456,511,9,1,430481491945,0,4,479,6271540339050] ++ [447,28450349943363,383,5285197143,255,-3801675224763,927,8,1,3857987809157,0,1,415,3443851935560,959,9,1,3161149993707,0,2,927,6271540339050,447,3874333427505,991,9,1,696837815450,0,2,927,28450349943363,479,3874333427505,1023,10,1,0,0,3,991,6968378154500,959,31611499937070,511,4304814919450]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,279,287,311,319,343,351,375,383,415,447,479,511,927,959,991,1023],42,1023,-14853898162745,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1622369173866,0,8430976200187,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,279,287,311,319,343,351,375,383,415,447,479,511,927,959,991,1023]⟩] [⟨1,1701028416953,0,8509635443274,[(0, -78659243087)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,279,287,311,319,343,351,375,383,415,447,479,511,927,959,991,1023]⟩]) (HAppend.hAppend [⟨2,1618332607047,0,9316141890415,[(0, 4036566819)],[2,3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,279,287,311,319,343,351,375,383,415,447,479,511,927,959,991,1023]⟩] (HAppend.hAppend [⟨3,1696991850134,0,9473460376589,[(2, -157318486174),(1, 8073133638)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,279,287,311,319,343,351,375,383,415,447,479,511,927,959,991,1023]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,1696991850134,0,10166261625220,[(1, 8073133638)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,279,287,311,319,343,351,375,383,415,447,479,511,927,959,991,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,1692955283315,0,11126049991716,[(5, 12109700457),(3, 12109700457)],[7,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,279,287,311,319,343,351,375,383,415,447,479,511,927,959,991,1023]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,725093783181,0,6557766175730,[(1, 1951869267544)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,927,959,991,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,721057216362,0,6545656475273,[(9, 12109700457),(3, 2927803901316)],[11,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,927,959,991,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,721057216362,0,7238457723904,[(9, 12109700457),(5, 2927803901316)],[13,15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,927,959,991,1023]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,717020649543,0,7222311456628,[(13, 16146267276),(11, 16146267276),(7, 3903738535088)],[15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,927,959,991,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,4628341715662,0,25761613496828,[(7, -11741545729388)],[23,31,55,63,87,95,119,127,159,191,223,255,279,287,311,319,343,351,375,383,415,447,479,511,927,959,991,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,3866648186922,0,24352602318095,[(23, 3808467643700),(15, -15748137686895)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,927,959,991,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,1000154034684,0,7662043748561,[(3, 2090513446350)],[35,39,43,47,55,63,119,127,191,255,311,319,375,383,447,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,996117467865,0,8617795548238,[(35, 16146267276),(7, 2787351261800)],[39,47,55,63,119,127,191,255,311,319,375,383,447,511,959,1023]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,24219400912,0,3758305213473,[(35, 3903738535088),(11, 2787351261800)],[43,47,63,127,191,255,319,383,447,511,959,1023]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,20182834093,0,3738122379378,[(43, 20182834095),(39, 4879673168860),(15, 3484189077250)],[47,63,127,191,255,319,383,447,511,959,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,3931503900212,0,24806592311125,[(39, -14676932161735),(23, 3484189077250)],[55,63,119,127,191,255,311,319,375,383,447,511,959,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,3169810371472,0,22635887603652,[(55, 4570161172440),(47, -18897765224274),(31, 4181026892700)],[63,127,191,255,319,383,447,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨18,1467191721955,0,9955863528293,[(23, 15805749968535)],[87,95,119,127,223,255,343,351,375,383,479,511,991,1023]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,705498193215,0,5385702355853,[(87, 4570161172440),(31, 18966899962242)],[95,127,223,255,351,383,479,511,991,1023]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨20,770353906505,0,5839692348883,[(87, 4181026892700),(55, 18966899962242)],[119,127,255,375,383,511,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,8660377765,0,507837647703,[(119, 5331854701180),(95, 4877864708150),(63, 22128049955949)],[127,255,383,511,1023]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,3866060942795,0,28205892174236,[(31, 3523464762)],[159,191,223,255,415,447,479,511,927,959,991,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,3169223127345,0,25792339644343,[(159, 4877864708150),(63, 4110708889)],[191,255,447,511,959,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,704910949088,0,6077842218287,[(159, 22128049955949),(95, 4110708889)],[223,255,479,511,991,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨25,8073133638,0,503139694687,[(223, 5574702523600),(191, 25289199949656),(127, 4697953016)],[255,511,1023]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨26,5050750073969,0,34183557303615,[(23, -2112041791535)],[279,287,311,319,343,351,375,383,415,447,479,511,927,959,991,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,4289056545229,0,32012852596142,[(279, 4570161172440),(31, -2534450149842)],[287,319,351,383,415,447,479,511,927,959,991,1023]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨28,4353912258519,0,32531698302462,[(279, 4181026892700),(55, -2534450149842)],[311,319,375,383,447,511,959,1023]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨29,3592218729779,0,29599300066249,[(311, 5331854701180),(287, 4877864708150),(63, -2956858508149)],[319,383,447,511,959,1023]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨30,1889600080262,0,15216657341373,[(279, 18966899962242),(87, -2534450149842)],[343,351,375,383,479,511,991,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨31,1127906551522,0,9884802640193,[(343, 5331854701180),(287, 22128049955949),(95, -2956858508149)],[351,383,479,511,991,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨32,1192762264812,0,10403648346513,[(343, 4877864708150),(311, 22128049955949),(119, -2956858508149)],[375,383,511,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨33,431068736072,0,4310100116593,[(375, 6093548229920),(351, 5574702523600),(319, 25289199949656),(127, -3379266866456)],[383,511,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨34,4288469301102,0,35865555208156,[(287, 4110708889),(159, -2956858508149)],[415,447,479,511,927,959,991,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨35,3591631485652,0,32755164862813,[(415, 5574702523600),(319, 4697953016),(191, -3379266866456)],[447,511,959,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨36,1127319307395,0,10576355258500,[(415, 25289199949656),(351, 4697953016),(223, -3379266866456)],[479,511,991,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨37,430481491945,0,4304814919450,[(479, 6271540339050),(447, 28450349943363),(383, 5285197143),(255, -3801675224763)],[511,1023]⟩]) (HAppend.hAppend (List.replicate 415 (default : Site)) (HAppend.hAppend [⟨38,3857987809157,0,35418728097863,[(415, 3443851935560)],[927,959,991,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨39,3161149993707,0,31611499937070,[(927, 6271540339050),(447, 3874333427505)],[959,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨40,696837815450,0,6968378154500,[(927, 28450349943363),(479, 3874333427505)],[991,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨41,0,0,0,[(991, 6968378154500),(959, 31611499937070),(511, 4304814919450)],[1023]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,279,287,311,319,343,351,375,383,415,447,479,511,927,959,991]⟩
def initial : Sparse.Cells := [(41, 809, 3906942829661976),(40, 109, -159313103509398),(39, 160, -3396601955089394),(38, 25, -626165730700671),(37, 540, -679135377013932),(36, 84, -569850129303222),(35, 135, -3450259745578148),(34, 25, -712262029089671),(33, 186, -450591921367442),(32, 28, -202327496237754),(31, 34, -259436348224636),(30, 6, -69710439458362),(29, 62, -1575788590082627),(28, 11, -299265763565487),(27, 14, -390190971877844),(26, 3, -86380582087886),(25, 135, -63797102924918),(24, 25, -146059809471459),(23, 48, -1139663152992954),(22, 11, -289603163546634),(21, 62, -131614574220985),(20, 11, -73501587388605),(19, 14, -99922745364710),(18, 3, -32627206807676),(17, 37, -903868597464863),(16, 8, -205152660956965),(15, 18, -151466826011170),(14, 5, -46625741595511),(13, 5, -62176110666759),(12, 2, -25750637461594),(11, 11, -289641921659016),(10, 3, -80044456713281),(9, 8, -95037766381675),(8, 2, -24965258808709),(7, 3, -37044634989493),(6, 1, -12980688138288),(5, 3, -44819819525117),(4, 1, -14924484272194),(3, 2, -29931664354294),(2, 1, -14849861595926),(1, 1, -14932557405832),(0, 1, -14853898162745)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,72,[]⟩]
def batchB001 : List Choice := [⟨3,52,[]⟩,⟨5,23,[]⟩,⟨7,12,[]⟩]
def batchB004 : List Choice := [⟨9,66,[]⟩,⟨11,26,[]⟩]
def batchB006 : List Choice := [⟨13,14,[]⟩,⟨15,10,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨35,23,[]⟩,⟨39,13,[]⟩,⟨43,12,[]⟩,⟨47,5,[]⟩,⟨55,0,[]⟩,⟨63,4,[]⟩]
def batchB016 : List Choice := [⟨87,21,[]⟩,⟨95,12,[]⟩,⟨119,8,[]⟩,⟨127,4,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨311,0,[]⟩,⟨319,0,[]⟩,⟨343,0,[]⟩,⟨351,0,[]⟩,⟨375,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩,⟨927,0,[]⟩,⟨959,0,[]⟩,⟨991,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB004 (HAppend.hAppend batchB006 batchB016)))⟩
end NOTTKernel.R04794

namespace NOTTKernel.R04794
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04794

namespace NOTTKernel.R04794
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04794

namespace NOTTKernel.R04794
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04794

namespace NOTTKernel.R04794
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04794

namespace NOTTKernel.R04794
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04794

namespace NOTTKernel.R04794
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04794

namespace NOTTKernel.R04794
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04794

namespace NOTTKernel.R04794
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB016 : batchB016.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04794

namespace NOTTKernel.R04794
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB004 (Sparse.both passB006 passB016)))
end NOTTKernel.R04794

namespace NOTTKernel.R04794
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,23,31,23,415],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04794
