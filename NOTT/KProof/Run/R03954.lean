import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03954
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,23,35],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10041905756231,[],[[142337700321500000,3,3,4,3],[42883114983920000,7,4,5],[26710431907040000000,1,7],[1622506527217000000000,5,5,7],[52382195290000000,1,0],[52382195290000000,1,1],[52382195290000000,1,2],[52382195290000000,1,3],[52382195290000000,1,4],[52382195290000000,1,5],[52382195290000000,1,6]]⟩
def wire : List Int := (([8,2,-23140288011451,31,0,0,0,2707710727405,0,0,1,1,0,2834846569175,0,1,0,-127135841770,2,1,1,5390838858019,0,1,0,-2683128130614,3,2,1,5517974699789,0,2,2,-254271683540,1,-5366256261228,5,2,1,2829608349646,0,1,1,10476439058,7,3,1,5512736480260] ++ ([0,2,5,-8049384391842,3,15714658587,9,2,1,1273857285133,0,1,1,3121978568084,11,3,1,3956985415747,0,2,9,-8049384391842,3,4682967852126,13,3,1,1268619065604,0,2,9,15714658587,5,4682967852126,15,4,1,3951747196218,0,3,13,-10732512522456,11,20952878116,7,6243957136168,23,4] ++ [1,1576703942629,0,1,7,15744130150524,31,5,1,15714658587,0,2,23,7804946420210,15,19680162688155,34,2,1,6428899082448,0,1,2,-2076120448858,35,3,1,6556034924218,0,2,34,-381407525310,3,-3114180673287,39,4,1,6550796704689,0,2,35,20952878116,7,-4152240897716,43,4,1,4995045640176])) ++ (([0,2,35,6243957136168,11,-4152240897716,47,5,1,4989807420647,0,3,43,26191097645,39,7804946420210,15,-5190301122145,55,5,1,2614764167058,0,2,39,19680162688155,23,-5190301122145,63,6,1,1053774883016,0,3,55,9365935704252,47,23616195225786,31,-6228361346574,87,5,1,1571465723100,0,1,23,26191097645] ++ [95,6,1,10476439058,0,2,87,9365935704252,31,31429317174,119,6,1,2609525947529,0,2,87,-6228361346574,55,31429317174,127,7,1,1048536663487,0,3,119,10926924988294,95,-7266421571003,63,36667536703,163,4,1,5507498260731,0,1,35,4194146653948,167,5,1,5502260041202,0,2,163,26191097645]) ++ ([39,5242683317435,171,5,1,3946508976689,0,2,163,7804946420210,43,5242683317435,175,6,1,3941270757160,0,3,171,31429317174,167,9365935704252,47,6291219980922,183,6,1,1566227503571,0,2,167,23616195225786,55,6291219980922,191,7,1,5238219529,0,3,183,10926924988294,175,27552227763417,63,7339756644409,247,7] ++ [1,1560989284042,0,2,183,36667536703,119,7339756644409,255,8,1,0,0,3,247,12487914272336,191,41905756232,127,8388293307896])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,87,95,119,127,163,167,171,175,183,191,247,255],31,255,-23140288011451,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2707710727405,0,13111508604667,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,87,95,119,127,163,167,171,175,183,191,247,255]⟩] (HAppend.hAppend [⟨1,2834846569175,0,13238644446437,[(0, -127135841770)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,163,167,171,175,183,191,247,255]⟩] [⟨2,5390838858019,0,24463820599848,[(0, -2683128130614)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,87,95,119,127,163,167,171,175,183,191,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5517974699789,0,24718092283388,[(2, -254271683540),(1, -5366256261228)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,163,167,171,175,183,191,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2829608349646,0,14783919071892,[(1, 10476439058)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,167,175,183,191,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,5512736480260,0,24702377624801,[(5, -8049384391842),(3, 15714658587)],[7,15,23,31,39,47,55,63,87,95,119,127,167,175,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1273857285133,0,10116665878353,[(1, 3121978568084)],[9,11,13,15,31,43,47,63,95,127,171,175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3956985415747,0,20854416620338,[(9, -8049384391842),(3, 4682967852126)],[11,15,31,43,47,63,95,127,171,175,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1268619065604,0,10100951219766,[(9, 15714658587),(5, 4682967852126)],[13,15,31,47,63,95,127,175,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3951747196218,0,20833463742222,[(13, -10732512522456),(11, 20952878116),(7, 6243957136168)],[15,31,47,63,95,127,175,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,1576703942629,0,8958247474277,[(7, 15744130150524)],[23,31,55,63,87,95,119,127,183,191,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,15714658587,0,1153301054067,[(23, 7804946420210),(15, 19680162688155)],[31,63,95,127,191,255]⟩] (List.replicate 2 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,6428899082448,0,36067306145854,[(2, -2076120448858)],[34,35,39,43,47,55,63,119,127,163,167,171,175,183,191,247,255]⟩] (HAppend.hAppend [⟨13,6556034924218,0,36448713671164,[(34, -381407525310),(3, -3114180673287)],[35,39,43,47,55,63,119,127,163,167,171,175,183,191,247,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,6550796704689,0,36427760793048,[(35, 20952878116),(7, -4152240897716)],[39,47,55,63,119,127,167,175,183,191,247,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,4995045640176,0,31024048724072,[(35, 6243957136168),(11, -4152240897716)],[43,47,63,127,171,175,191,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,4989807420647,0,30997857626427,[(43, 26191097645),(39, 7804946420210),(15, -5190301122145)],[47,63,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,2614764167058,0,16747598104893,[(39, 19680162688155),(23, -5190301122145)],[55,63,119,127,183,191,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,1053774883016,0,7381662400641,[(55, 9365935704252),(47, 23616195225786),(31, -6228361346574)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨19,1571465723100,0,10487807441145,[(23, 26191097645)],[87,95,119,127,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,10476439058,0,1121871736893,[(87, 9365935704252),(31, 31429317174)],[95,127,255]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,2609525947529,0,19315218296190,[(87, -6228361346574),(55, 31429317174)],[119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨22,1048536663487,0,8388293307896,[(119, 10926924988294),(95, -7266421571003),(63, 36667536703)],[127,255]⟩] (List.replicate 35 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,5507498260731,0,34611217067957,[(35, 4194146653948)],[163,167,171,175,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨24,5502260041202,0,34585025970312,[(163, 26191097645),(39, 5242683317435)],[167,175,183,191,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨25,3946508976689,0,27625562836823,[(163, 7804946420210),(43, 5242683317435)],[171,175,191,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,3941270757160,0,27594133519649,[(171, 31429317174),(167, 9365935704252),(47, 6291219980922)],[175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,1566227503571,0,10968830744526,[(167, 23616195225786),(55, 6291219980922)],[183,191,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,5238219529,0,41905756232,[(183, 10926924988294),(175, 27552227763417),(63, 7339756644409)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 55 (default : Site)) [⟨29,1560989284042,0,12487914272336,[(183, 36667536703),(119, 7339756644409)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨30,0,0,0,[(247, 12487914272336),(191, 41905756232),(127, 8388293307896)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,87,95,119,127,163,167,171,175,183,191,247]⟩
def initial : Sparse.Cells := [(30, 192, 775305480364650),(29, 30, -179567292960346),(28, 96, 475737587403885),(27, 18, -87382246379010),(26, 38, -740079480091982),(25, 9, -178253080876063),(24, 9, -232704368134018),(23, 3, -76638233441017),(22, 66, -453152553168377),(21, 12, -180922141974898),(20, 14, -69030053826464),(19, 3, -38675306684378),(18, 40, -234060256700621),(17, 9, -123844615105364),(16, 20, -539522715893175),(15, 6, -156485786600286),(14, 6, -187600807890546),(13, 3, -89220673402861),(12, 1, -27899536590923),(11, 11, -58798276743756),(10, 3, -38753879977313),(9, 8, -200900537532313),(8, 2, -38703710188587),(7, 3, -73540261912781),(6, 1, -20145445285137),(5, 3, -85986270428885),(4, 1, -23256947414163),(3, 2, -54711367940054),(2, 1, -25823416142065),(1, 1, -23267423853221),(0, 1, -23140288011451)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,9,[]⟩,⟨3,10,[]⟩,⟨5,21,[]⟩,⟨7,8,[]⟩,⟨9,25,[]⟩,⟨11,9,[]⟩]
def batchB006 : List Choice := [⟨13,13,[]⟩,⟨15,8,[]⟩,⟨23,12,[]⟩,⟨31,4,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,2,[]⟩,⟨95,1,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨163,0,[]⟩,⟨167,0,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB006)⟩
end NOTTKernel.R03954

namespace NOTTKernel.R03954
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03954

namespace NOTTKernel.R03954
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03954

namespace NOTTKernel.R03954
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03954

namespace NOTTKernel.R03954
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03954

namespace NOTTKernel.R03954
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03954

namespace NOTTKernel.R03954
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB006)
end NOTTKernel.R03954

namespace NOTTKernel.R03954
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,23,35],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03954
