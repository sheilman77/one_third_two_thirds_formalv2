import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05063
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,23,23,511],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10048066262999,[],[[38459644912150000,7,6,7],[30770177543920000,7,7,8],[22474823434650000000,1,9],[834342037227000000000,5,8,9],[48066263000000000,1,0],[48066263000000000,1,1],[48066263000000000,1,2],[48066263000000000,1,3],[48066263000000000,1,4],[48066263000000000,1,5],[48066263000000000,1,6],[48066263000000000,1,7],[48066263000000000,1,8]]⟩
def wire : List Int := ((([10,2,-23500139186099,39,0,0,0,2290741980163,0,0,1,1,0,2285935353863,0,1,0,4806626300,2,1,1,2285935353863,0,1,0,4806626300,3,2,1,2281128727563,0,2,2,9613252600,1,9613252600,5,2,1,2281128727563,0,1,1,9613252600,7,3,1,2276322101263] ++ [0,2,5,14419878900,3,14419878900,9,2,1,2281128727563,0,1,1,9613252600,11,3,1,2276322101263,0,2,9,14419878900,3,14419878900,13,3,1,2276322101263,0,2,9,14419878900,5,14419878900,15,4,1,2271515474963,0,3,13,19226505200,11,19226505200,7,19226505200,23,4]) ++ ([1,4826564749337,0,1,7,-10200970592296,31,5,1,4821758123037,0,2,23,24033131500,15,-12751213240370,35,3,1,2276322101263,0,1,3,14419878900,39,4,1,2271515474963,0,2,35,19226505200,7,19226505200,43,4,1,2271515474963,0,2,35,19226505200,11,19226505200,47,5,1,2266708848663] ++ [0,3,43,24033131500,39,24033131500,15,24033131500,55,5,1,4821758123037,0,2,39,-12751213240370,23,24033131500,63,6,1,4816951496737,0,3,55,28839757800,47,-15301455888444,31,28839757800,95,6,1,15072531231,0,1,31,28840113550836,127,7,1,10265904931,0,2,95,33646384100,63,33646799142642])) ++ (([151,5,1,4825912097006,0,1,23,3263261655,159,6,1,4821105470706,0,2,151,28839757800,31,3915913986,183,6,1,4821105470706,0,2,151,28839757800,55,3915913986,191,7,1,4816298844406,0,3,183,33646384100,159,33646384100,63,4568566317,223,7,1,14419878900,0,2,159,33646799142642] ++ [95,4568566317,255,8,1,9613252600,0,3,223,38453010400,191,38453484734448,127,5221218648,279,5,1,6230091802975,0,1,23,-7017635268190,287,6,1,6225285176675,0,2,279,28839757800,31,-8421162321828,311,6,1,6225285176675,0,2,279,28839757800,55,-8421162321828,319,7,1,6220478550375,0,3]) ++ ([311,33646384100,287,33646384100,63,-9824689375466,351,7,1,1418599584869,0,2,287,33646799142642,95,-9824689375466,383,8,1,1413792958569,0,3,351,38453010400,319,38453484734448,127,-11228216429104,407,6,1,6229439150644,0,2,279,3915913986,151,-8421162321828,415,7,1,6224632524344,0,3,407,33646384100,287,4568566317] ++ ([159,-9824689375466,439,7,1,6224632524344,0,3,407,33646384100,311,4568566317,183,-9824689375466,447,8,1,6219825898044,0,4,439,38453010400,415,38453010400,319,5221218648,191,-11228216429104,479,8,1,1417946932538,0,3,415,38453484734448,351,5221218648,223,-11228216429104,511,9,1,1413140306238,0,4,479,43259636700] ++ [447,43260170326254,383,5873870979,255,-12631743482742,1023,10,1,0,0,1,511,14131403062380]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,1023],39,1023,-23500139186099,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2290741980163,0,17675493755852,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,1023]⟩] [⟨1,2285935353863,0,17670687129552,[(0, 4806626300)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,1023]⟩]) (HAppend.hAppend [⟨2,2285935353863,0,17670687129552,[(0, 4806626300)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,1023]⟩] [⟨3,2281128727563,0,17661073876952,[(2, 9613252600),(1, 9613252600)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2281128727563,0,17661073876952,[(1, 9613252600)],[5,7,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2276322101263,0,17646653998052,[(5, 14419878900),(3, 14419878900)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,1023]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,2281128727563,0,17661073876952,[(1, 9613252600)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2276322101263,0,17646653998052,[(9, 14419878900),(3, 14419878900)],[11,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,2276322101263,0,17646653998052,[(9, 14419878900),(5, 14419878900)],[13,15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,2271515474963,0,17627427492852,[(13, 19226505200),(11, 19226505200),(7, 19226505200)],[15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4826564749337,0,30402673864722,[(7, -10200970592296)],[23,31,55,63,95,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,4821758123037,0,30378640733222,[(23, 24033131500),(15, -12751213240370)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,2276322101263,0,19893483689184,[(3, 14419878900)],[35,39,43,47,55,63,127,183,191,255,311,319,383,439,447,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,2271515474963,0,19874257183984,[(35, 19226505200),(7, 19226505200)],[39,47,55,63,127,183,191,255,311,319,383,439,447,511,1023]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,2271515474963,0,19874257183984,[(35, 19226505200),(11, 19226505200)],[43,47,63,127,191,255,319,383,447,511,1023]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,2266708848663,0,19850224052484,[(43, 24033131500),(39, 24033131500),(15, 24033131500)],[47,63,127,191,255,319,383,447,511,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,4821758123037,0,35180519698728,[(39, -12751213240370),(23, 24033131500)],[55,63,127,183,191,255,311,319,383,439,447,511,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,4816951496737,0,35151679940928,[(55, 28839757800),(47, -15301455888444),(31, 28839757800)],[63,127,191,255,319,383,447,511,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,15072531231,0,1538527182386,[(31, 28840113550836)],[95,127,223,255,351,383,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨19,10265904931,0,1504880798286,[(95, 33646384100),(63, 33646799142642)],[127,255,383,511,1023]⟩] (List.replicate 23 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,4825912097006,0,35213751490480,[(23, 3263261655)],[151,159,183,191,223,255,407,415,439,447,479,511,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨21,4821105470706,0,35184911732680,[(151, 28839757800),(31, 3915913986)],[159,191,223,255,415,447,479,511,1023]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,4821105470706,0,39986790698186,[(151, 28839757800),(55, 3915913986)],[183,191,255,439,447,511,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨23,4816298844406,0,39953144314086,[(183, 33646384100),(159, 33646384100),(63, 4568566317)],[191,255,447,511,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,14419878900,0,1538112590038,[(159, 33646799142642),(95, 4568566317)],[223,255,479,511,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,9613252600,0,1499659579638,[(223, 38453010400),(191, 38453484734448),(127, 5221218648)],[255,511,1023]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨26,6230091802975,0,47851368844201,[(23, -7017635268190)],[279,287,311,319,351,383,407,415,439,447,479,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,6225285176675,0,47822529086401,[(279, 28839757800),(31, -8421162321828)],[287,319,351,383,415,447,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨28,6225285176675,0,52624408051907,[(279, 28839757800),(55, -8421162321828)],[311,319,383,439,447,511,1023]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨29,6220478550375,0,52590761667807,[(311, 33646384100),(287, 33646384100),(63, -9824689375466)],[319,383,447,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨30,1418599584869,0,14175729943759,[(287, 33646799142642),(95, -9824689375466)],[351,383,479,511,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨31,1413792958569,0,14137276933359,[(351, 38453010400),(319, 38453484734448),(127, -11228216429104)],[383,511,1023]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨32,6229439150644,0,52661793817628,[(279, 3915913986),(151, -8421162321828)],[407,415,439,447,479,511,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨33,6224632524344,0,52628147433528,[(407, 33646384100),(287, 4568566317),(159, -9824689375466)],[415,447,479,511,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨34,6224632524344,0,57430026399034,[(407, 33646384100),(311, 4568566317),(183, -9824689375466)],[439,447,511,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨35,6219825898044,0,57391573388634,[(439, 38453010400),(415, 38453010400),(319, 5221218648),(191, -11228216429104)],[447,511,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨36,1417946932538,0,14174662699080,[(415, 38453484734448),(351, 5221218648),(223, -11228216429104)],[479,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨37,1413140306238,0,14131403062380,[(479, 43259636700),(447, 43260170326254),(383, 5873870979),(255, -12631743482742)],[511,1023]⟩] (HAppend.hAppend (List.replicate 511 (default : Site)) [⟨38,0,0,0,[(511, 14131403062380)],[1023]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511]⟩
def initial : Sparse.Cells := [(38, 540, 3052462906051634),(37, 540, -4578494747633566),(36, 84, -864605958484122),(35, 186, -8436688917816558),(34, 28, -1210311877791111),(33, 34, -1482243696422898),(32, 6, -248328475366701),(31, 135, -1474841393025815),(30, 25, -315533128157079),(29, 62, -2808288074352292),(28, 11, -471313636652209),(27, 14, -605186982108100),(26, 3, -122069715866355),(25, 135, -147891570885110),(24, 25, -93672734613977),(23, 62, -2242403652846785),(22, 11, -382850315176162),(21, 14, -491448425924611),(20, 3, -101007020276820),(19, 48, -197143180715228),(18, 11, -73329750915841),(17, 37, -1369115108302241),(16, 8, -281961141484630),(15, 18, -421704716248782),(14, 5, -117260364615495),(13, 5, -117260364615495),(12, 2, -46942598856598),(11, 11, -390570999975037),(10, 3, -101016810061785),(9, 8, -187616583384792),(8, 2, -46942598856598),(7, 3, -70413898284897),(6, 1, -23485719307199),(5, 3, -70413898284897),(4, 1, -23485719307199),(3, 2, -46971438614398),(2, 1, -23495332559799),(1, 1, -23495332559799),(0, 1, -23500139186099)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,29,[]⟩,⟨3,28,[]⟩,⟨5,21,[]⟩]
def batchB003 : List Choice := [⟨7,19,[]⟩,⟨9,28,[]⟩,⟨11,26,[]⟩]
def batchB006 : List Choice := [⟨13,25,[]⟩,⟨15,24,[]⟩,⟨23,14,[]⟩,⟨31,18,[]⟩,⟨35,9,[]⟩]
def batchB011 : List Choice := [⟨39,5,[]⟩,⟨43,6,[]⟩,⟨47,5,[]⟩,⟨55,0,[]⟩,⟨63,4,[]⟩,⟨95,20,[]⟩,⟨127,4,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,3,[]⟩,⟨255,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨311,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨407,0,[]⟩,⟨415,0,[]⟩,⟨439,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB003) (HAppend.hAppend batchB006 batchB011))⟩
end NOTTKernel.R05063

namespace NOTTKernel.R05063
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05063

namespace NOTTKernel.R05063
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05063

namespace NOTTKernel.R05063
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05063

namespace NOTTKernel.R05063
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05063

namespace NOTTKernel.R05063
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05063

namespace NOTTKernel.R05063
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05063

namespace NOTTKernel.R05063
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05063

namespace NOTTKernel.R05063
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB003) (Sparse.both passB006 passB011))
end NOTTKernel.R05063

namespace NOTTKernel.R05063
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,23,23,511],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05063
