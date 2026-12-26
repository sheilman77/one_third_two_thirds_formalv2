import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01866
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,3,18],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005967478978,[],[[388490913664500000,0,2,3],[555939243563500000,0,3,4],[1019803696700000,4,3,4],[243905767120000000,1,5],[5228148080340000000,1,6],[8524969970000000,1,0],[8524969970000000,1,1],[8524969970000000,1,2],[8524969970000000,1,3],[8524969970000000,1,4]]⟩
def wire : List Int := (([7,2,-7716428302399,32,0,0,0,551467869729,0,0,1,1,0,551357789824,0,1,0,110079905,2,1,1,551357789824,0,1,0,110079905,3,2,1,551247709919,0,2,2,220159810,1,220159810,5,2,1,550505292827,0,1,1,1704993994,7,3,1,550395212922] ++ ([0,2,5,330239715,3,2557490991,9,2,1,539564838769,0,1,1,3908495038755,11,3,1,539454758864,0,2,9,330239715,3,3920287989810,13,3,1,538712341772,0,2,9,2557490991,5,35378853165,15,4,1,538602261867,0,3,13,440319620,11,3409987988,7,47171804220,18,2] ++ [1,559960912703,0,1,2,5542186189877,19,3,1,559850832798,0,2,18,330239715,3,5533583066998,23,4,1,558998335801,0,2,19,3409987988,7,5524979944119,27,4,1,548057881743,0,2,19,3932080940865,11,-34412491516,31,5,1,547205384746,0,3,27,4262484985,23,58964755275,15,-43015614395])) ++ (([35,3,1,526857133207,0,1,3,73171730136,39,4,1,526004636210,0,2,35,3409987988,7,97562306848,43,4,1,515064182152,0,2,35,3932080940865,11,97562306848,47,5,1,514211685155,0,3,43,4262484985,39,58964755275,15,121952883560,51,4,1,535460256086,0,2,35,5524979944119] ++ [19,97562306848,55,5,1,534607759089,0,3,51,4262484985,39,5516376821240,23,121952883560,59,5,1,523667305031,0,3,51,3943873891920,43,-43015614395,27,121952883560,63,6,1,522814808034,0,4,59,5114981982,55,70757706330,47,-51618737274,31,146343460272,82,3,1,37146104669,0,1,18,1568444424102]) ++ ([83,4,1,37036024764,0,2,82,440319620,19,2091259232136,87,5,1,36183527767,0,2,83,4262484985,23,2614074040170,91,5,1,25243073709,0,2,83,3943873891920,27,2614074040170,95,6,1,24390576712,0,3,91,5114981982,87,70757706330,31,3136888848204,115,5,1,12645448052,0,2] ++ [83,121952883560,51,2614074040170,119,6,1,11792951055,0,3,115,5114981982,87,146343460272,55,3136888848204,123,6,1,852496997,0,3,115,3955666842975,91,146343460272,59,3136888848204,127,7,1,0,0,4,123,5967478979,119,82550657385,95,170734036984,63,3659703656238])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,35,39,43,47,51,55,59,63,82,83,87,91,95,115,119,123,127],32,127,-7716428302399,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,551467869729,0,3302241517477,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,35,39,43,47,51,55,59,63,82,83,87,91,95,115,119,123,127]⟩] (HAppend.hAppend [⟨1,551357789824,0,3302131437572,[(0, 110079905)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,83,87,91,95,115,119,123,127]⟩] [⟨2,551357789824,0,3314556725814,[(0, 110079905)],[2,3,7,11,15,18,19,23,27,31,35,39,43,47,51,55,59,63,82,83,87,91,95,115,119,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,551247709919,0,3314336566004,[(2, 220159810),(1, 220159810)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,83,87,91,95,115,119,123,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,550505292827,0,3300426443578,[(1, 1704993994)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,550395212922,0,3311779075013,[(5, 330239715),(3, 2557490991)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,539564838769,0,2732302727620,[(1, 3908495038755)],[9,11,13,15,27,31,43,47,59,63,91,95,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,539454758864,0,2731972487905,[(9, 330239715),(3, 3920287989810)],[11,15,27,31,43,47,59,63,91,95,123,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,538712341772,0,3265047590413,[(9, 2557490991),(5, 35378853165)],[13,15,31,47,63,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,538602261867,0,3264607270793,[(13, 440319620),(11, 3409987988),(7, 47171804220)],[15,31,47,63,95,127]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,559960912703,0,1778503266649,[(2, 5542186189877)],[18,19,23,27,31,51,55,59,63,82,83,87,91,95,115,119,123,127]⟩] [⟨11,559850832798,0,2300877755063,[(18, 330239715),(3, 5533583066998)],[19,23,27,31,51,55,59,63,83,87,91,95,115,119,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,558998335801,0,2842968157827,[(19, 3409987988),(7, 5524979944119)],[23,31,55,63,87,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,548057881743,0,2766384979421,[(19, 3932080940865),(11, -34412491516)],[27,31,59,63,91,95,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,547205384746,0,3307622885188,[(27, 4262484985),(23, 58964755275),(15, -43015614395)],[31,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,526857133207,0,3670459662227,[(3, 73171730136)],[35,39,43,47,51,55,59,63,115,119,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,526004636210,0,3667049674239,[(35, 3409987988),(7, 97562306848)],[39,47,55,63,119,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,515064182152,0,3099840712788,[(35, 3932080940865),(11, 97562306848)],[43,47,59,63,123,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,514211685155,0,3608084918964,[(43, 4262484985),(39, 58964755275),(15, 121952883560)],[47,63,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨19,535460256086,0,2701739679537,[(35, 5524979944119),(19, 97562306848)],[51,55,59,63,115,119,123,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨20,534607759089,0,3219439505589,[(51, 4262484985),(39, 5516376821240),(23, 121952883560)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,523667305031,0,3142856327183,[(51, 3943873891920),(43, -43015614395),(27, 121952883560)],[59,63,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,522814808034,0,3659703656238,[(59, 5114981982),(55, 70757706330),(47, -51618737274),(31, 146343460272)],[63,127]⟩]) (HAppend.hAppend (List.replicate 18 (default : Site)) [⟨23,37146104669,0,210058842547,[(18, 1568444424102)],[82,83,87,91,95,115,119,123,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,37036024764,0,209618522927,[(82, 440319620),(19, 2091259232136)],[83,87,91,95,115,119,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨25,36183527767,0,228894117657,[(83, 4262484985),(23, 2614074040170)],[87,95,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,25243073709,0,152310939251,[(83, 3943873891920),(27, 2614074040170)],[91,95,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,24390576712,0,170734036984,[(91, 5114981982),(87, 70757706330),(31, 3136888848204)],[95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 19 (default : Site)) [⟨28,12645448052,0,87665639367,[(83, 121952883560),(51, 2614074040170)],[115,119,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨29,11792951055,0,82550657385,[(115, 5114981982),(87, 146343460272),(55, 3136888848204)],[119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨30,852496997,0,5967478979,[(115, 3955666842975),(91, 146343460272),(59, 3136888848204)],[123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨31,0,0,0,[(123, 5967478979),(119, 82550657385),(95, 170734036984),(63, 3659703656238)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,35,39,43,47,51,55,59,63,82,83,87,91,95,115,119,123]⟩
def initial : Sparse.Cells := [(31, 180, 199974250207720),(30, 35, 98786113954244),(29, 35, 22271840584664),(28, 9, 2205842717741),(27, 40, 24400291043330),(26, 10, 24344698905940),(25, 10, 1736166684075),(24, 4, -870301376761),(23, 1, -605687608515),(22, 70, -211590747563278),(21, 16, -15019085430196),(20, 16, -33369859828974),(19, 5, -10482037640588),(18, 18, -101236418857723),(17, 5, -18528116952594),(16, 5, -38127709900747),(15, 2, -15285852665096),(14, 20, -65177078393885),(13, 6, -6244939525999),(12, 6, -13095026120124),(11, 3, -6538831784274),(10, 1, -2174132032617),(9, 8, -45872351274162),(8, 2, -11484500068083),(7, 3, -11399113089772),(6, 1, -3807823183739),(5, 3, -23141364132171),(4, 1, -7714613228500),(3, 2, -15432196125368),(2, 1, -7716318222494),(1, 1, -7716318222494),(0, 1, -7716428302399)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,47,[]⟩,⟨3,26,[]⟩]
def batchB002 : List Choice := [⟨5,37,[13,14,19,25]⟩,⟨7,10,[]⟩,⟨9,6,[]⟩,⟨11,4,[]⟩,⟨13,11,[1,6]⟩,⟨15,3,[]⟩,⟨18,2,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨35,10,[]⟩]
def batchB014 : List Choice := [⟨39,4,[]⟩,⟨43,2,[]⟩,⟨47,1,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨82,7,[]⟩,⟨83,0,[]⟩,⟨87,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨115,0,[]⟩,⟨119,0,[]⟩,⟨123,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB014))⟩
end NOTTKernel.R01866

namespace NOTTKernel.R01866
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01866

namespace NOTTKernel.R01866
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01866

namespace NOTTKernel.R01866
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01866

namespace NOTTKernel.R01866
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01866

namespace NOTTKernel.R01866
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01866

namespace NOTTKernel.R01866
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB014 : batchB014.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01866

namespace NOTTKernel.R01866
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB014))
end NOTTKernel.R01866

namespace NOTTKernel.R01866
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,3,18],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01866
