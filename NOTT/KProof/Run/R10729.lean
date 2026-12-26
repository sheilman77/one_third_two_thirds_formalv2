import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10729
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,31,31,7],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10051218728479,[],[[1348141047680000,7,6,7],[31288667803780000,7,7,8],[3607452334476000,13,5,7,8],[6257733560756000000,32,8,500,4721,9442,3],[56909698310000000,1,0],[56909698310000000,1,1],[56909698310000000,1,2],[56909698310000000,1,3],[56909698310000000,1,4],[56909698310000000,1,5],[56909698310000000,1,6],[56909698310000000,1,7],[56909698310000000,1,8]]⟩
def wire : List Int := (([9,7,-22555000620289,25,0,0,0,3180085508855,0,0,1,1,0,3174394539024,0,1,0,5690969831,2,1,0,3174394539024,0,1,0,5690969831,3,2,1,3168703569193,0,2,2,11381939662,1,11381939662,5,2,1,3168703569193,0,1,1,11381939662,7,3,1,3940692437625] ++ ([0,2,5,-2315966605296,3,-2315966605296,15,4,1,3935001467794,0,1,7,22763879324,31,5,1,3962818543704,0,1,15,-139085379550,63,6,1,349675239397,0,1,31,21678859825842,95,6,1,3788805423365,0,1,31,1044078722034,127,7,1,175662119058,0,2,95,25292003130149,63,1218091842373] ++ [159,6,1,3792847394477,0,1,31,1019826895362,191,7,1,179704090170,0,2,159,25292003130149,63,1189798044589,223,7,1,3618834274138,0,2,159,1218091842373,95,1189798044589,255,8,1,5690969831,0,3,223,28905146434456,191,1392104962712,127,1359769193816,263,4,1,3935001467794,0,1,7,22763879324])) ++ ([271,5,1,3929310497963,0,2,263,28454849155,15,28454849155,287,6,1,3957127573873,0,2,271,-166902455460,31,34145818986,319,7,1,343984269566,0,2,287,25292003130149,63,39836788817,351,7,1,3783114453534,0,2,287,1218091842373,95,39836788817,383,8,1,169971149227,0,3,351,28905146434456] ++ ([319,1392104962712,127,45527758648,415,7,1,3787156424646,0,2,287,1189798044589,159,39836788817,447,8,1,174013120339,0,3,415,28905146434456,319,1359769193816,191,45527758648,479,8,1,3613143304307,0,3,415,1392104962712,351,1359769193816,223,45527758648,511,9,1,0,0,4,479,32518289738763,447,1566118083051] ++ [383,1529740343043,255,51218728479])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,95,127,159,191,223,255,263,271,287,319,351,383,415,447,479,511],25,511,-22555000620289,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3180085508855,0,21892724394481,[],[0,1,2,3,5,7,15,31,63,95,127,159,191,223,255,263,271,287,319,351,383,415,447,479,511]⟩] [⟨1,3174394539024,0,21887033424650,[(0, 5690969831)],[1,3,5,7,15,31,63,95,127,159,191,223,255,263,271,287,319,351,383,415,447,479,511]⟩]) (HAppend.hAppend [⟨2,3174394539024,0,21887033424650,[(0, 5690969831)],[2,3,7,15,31,63,95,127,159,191,223,255,263,271,287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend [⟨3,3168703569193,0,21875651484988,[(2, 11381939662),(1, 11381939662)],[3,7,15,31,63,95,127,159,191,223,255,263,271,287,319,351,383,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3168703569193,0,21875651484988,[(1, 11381939662)],[5,7,15,31,63,95,127,159,191,223,255,263,271,287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3940692437625,0,24191618090284,[(5, -2315966605296),(3, -2315966605296)],[7,15,31,63,95,127,159,191,223,255,263,271,287,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,3935001467794,0,24168854210960,[(7, 22763879324)],[15,31,63,95,127,159,191,223,255,271,287,319,351,383,415,447,479,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,3962818543704,0,24307939590510,[(15, -139085379550)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨8,349675239397,0,2629079764668,[(31, 21678859825842)],[63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨9,3788805423365,0,26702991052444,[(31, 1044078722034)],[95,127,223,255,351,383,479,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,175662119058,0,1410987922295,[(95, 25292003130149),(63, 1218091842373)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,3792847394477,0,26735326821340,[(31, 1019826895362)],[159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨12,179704090170,0,1443323691191,[(159, 25292003130149),(63, 1189798044589)],[191,255,447,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,3618834274138,0,28956365162935,[(159, 1218091842373),(95, 1189798044589)],[223,255,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨14,5690969831,0,51218728479,[(223, 28905146434456),(191, 1392104962712),(127, 1359769193816)],[255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,3935001467794,0,28075400829599,[(7, 22763879324)],[263,271,287,319,351,383,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,3929310497963,0,28046945980444,[(263, 28454849155),(15, 28454849155)],[271,287,319,351,383,415,447,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨17,3957127573873,0,28213848435904,[(271, -166902455460),(31, 34145818986)],[287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,343984269566,0,2921845305755,[(287, 25292003130149),(63, 39836788817)],[319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨19,3783114453534,0,30434886777499,[(287, 1218091842373),(95, 39836788817)],[351,383,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨20,169971149227,0,1529740343043,[(351, 28905146434456),(319, 1392104962712),(127, 45527758648)],[383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,3787156424646,0,30471264517507,[(287, 1189798044589),(159, 39836788817)],[415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,174013120339,0,1566118083051,[(415, 28905146434456),(319, 1359769193816),(191, 45527758648)],[447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨23,3613143304307,0,32518289738763,[(415, 1392104962712),(351, 1359769193816),(223, 45527758648)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,0,0,0,[(479, 32518289738763),(447, 1566118083051),(383, 1529740343043),(255, 51218728479)],[511]⟩]))))))).toArray,[3,5,7,15,31,63,95,127,159,191,223,255,263,271,287,319,351,383,415,447,479]⟩
def initial : Sparse.Cells := [(24, 108, 582814406550060),(23, 30, -674081156785638),(22, 30, 68770962951450),(21, 12, -285649152245550),(20, 30, 69644028711642),(19, 12, -285321752585478),(18, 12, -6752207684070),(17, 9, -224625678250434),(16, 6, -148816053525678),(15, 3, -74493391310304),(14, 18, 49134189614274),(13, 6, -136405908384834),(12, 6, -2279831210082),(11, 3, -71851166762868),(10, 6, -2122194336714),(9, 3, -71778411282852),(8, 3, -9874067971428),(7, 3, -74910647448954),(6, 3, -74493391310304),(5, 3, -74561682948276),(4, 1, -22537927710796),(3, 2, -45075855421592),(2, 1, -22549309650458),(1, 1, -22549309650458),(0, 1, -22555000620289)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,1,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10729

namespace NOTTKernel.R10729
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10729

namespace NOTTKernel.R10729
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10729

namespace NOTTKernel.R10729
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10729

namespace NOTTKernel.R10729
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10729

namespace NOTTKernel.R10729
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10729

namespace NOTTKernel.R10729
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,31,31,7],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10729
