import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07259
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,47,95],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001394621145,[],[[861474617951900000,0,0,1],[110881784647800000,0,7,8],[13821798700150000000,26,8,20,177],[1549579050000000,1,0],[1549579050000000,1,1],[1549579050000000,1,2],[1549579050000000,1,3],[1549579050000000,1,4],[1549579050000000,1,5],[1549579050000000,1,6],[1549579050000000,1,7],[1549579050000000,1,8]]⟩
def wire : List Int := (([9,1,-5700081485886,21,0,0,0,277830595148,0,0,1,1,1,277675637243,0,1,0,154957905,2,1,1,277675637243,0,1,0,8614901137424,3,2,1,277520679338,0,2,2,309915810,1,309915810,5,2,1,277520679338,0,1,1,309915810,7,3,1,277365721433] ++ [0,2,5,464873715,3,464873715,11,3,1,277365721433,0,1,3,464873715,15,4,1,277210763528,0,2,11,619831620,7,619831620,21,3,1,277365721433,0,1,5,464873715,23,4,1,277210763528,0,2,21,619831620,7,619831620,31,5,1,277055805623,0,2]) ++ ([23,774789525,15,774789525,47,5,1,277055805623,0,1,15,774789525,63,6,1,276900847718,0,2,47,929747430,31,929747430,95,6,1,276900847718,0,1,31,929747430,127,7,1,276745889813,0,2,95,1084705335,63,1084705335,175,6,1,276900847718,0,1,47,929747430] ++ [191,7,1,276745889813,0,2,175,1084705335,63,1084705335,255,8,1,276590931908,0,2,191,1239663240,127,1239663240,351,7,1,309915810,0,1,95,3044954369834,383,8,1,154957905,0,2,351,1239663240,127,3321545301742,511,9,1,0,0,2,383,1394621145,255,2489318387172]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,351,383,511],21,511,-5700081485886,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,277830595148,0,2494896871752,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,351,383,511]⟩] [⟨1,277675637243,0,2494741913847,[(0, 154957905)],[1,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,351,383,511]⟩]) (HAppend.hAppend [⟨2,277675637243,0,2494741913847,[(0, 8614901137424)],[2,3,7,11,15,23,31,47,63,95,127,175,191,255,351,383,511]⟩] [⟨3,277520679338,0,2494431998037,[(2, 309915810),(1, 309915810)],[3,7,11,15,23,31,47,63,95,127,175,191,255,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,277520679338,0,2494431998037,[(1, 309915810)],[5,7,15,21,23,31,47,63,95,127,175,191,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,277365721433,0,2493967124322,[(5, 464873715),(3, 464873715)],[7,15,23,31,47,63,95,127,175,191,255,351,383,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,277365721433,0,2493967124322,[(3, 464873715)],[11,15,31,47,63,95,127,175,191,255,351,383,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,277210763528,0,2493347292702,[(11, 619831620),(7, 619831620)],[15,31,47,63,95,127,175,191,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,277365721433,0,2493967124322,[(5, 464873715)],[21,23,31,63,95,127,191,255,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,277210763528,0,2493347292702,[(21, 619831620),(7, 619831620)],[23,31,63,95,127,191,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,277055805623,0,2492572503177,[(23, 774789525),(15, 774789525)],[31,63,95,127,191,255,351,383,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,277055805623,0,2492572503177,[(15, 774789525)],[47,63,127,175,191,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,276900847718,0,2491642755747,[(47, 929747430),(31, 929747430)],[63,127,191,255,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,276900847718,0,2491642755747,[(31, 929747430)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨14,276745889813,0,2490558050412,[(95, 1084705335),(63, 1084705335)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨15,276900847718,0,2491642755747,[(47, 929747430)],[175,191,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,276745889813,0,2490558050412,[(175, 1084705335),(63, 1084705335)],[191,255,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨17,276590931908,0,2489318387172,[(191, 1239663240),(127, 1239663240)],[255,511]⟩] (List.replicate 95 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,309915810,0,2634284385,[(95, 3044954369834)],[351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,154957905,0,1394621145,[(351, 1239663240),(127, 3321545301742)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨20,0,0,0,[(383, 1394621145),(255, 2489318387172)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,351,383]⟩
def initial : Sparse.Cells := [(20, 74, 10948035374751),(19, 32, 16299968598954),(18, 9, 1977381538134),(17, 42, -109947933362067),(16, 19, -47915887369741),(15, 5, -11254644490367),(14, 23, -62084111848406),(13, 9, -25427207790372),(12, 14, -36681852280739),(11, 5, -11259293227517),(10, 9, -25435575517242),(9, 4, -14179381447825),(8, 1, -5699151738456),(7, 5, -11263167175142),(6, 2, -2783557297393),(5, 3, -8482709035849),(4, 1, -5699616612171),(3, 2, -2784487044823),(2, 1, 2914819651538),(1, 1, -5699926527981),(0, 1, -5700081485886)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,130,[]⟩]
def batchB001 : List Choice := [⟨2,0,[]⟩,⟨3,3,[]⟩,⟨5,53,[]⟩,⟨7,5,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,16,[]⟩,⟨23,5,[]⟩,⟨31,2,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩]
def batchB012 : List Choice := [⟨95,1,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB012))⟩
end NOTTKernel.R07259

namespace NOTTKernel.R07259
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07259

namespace NOTTKernel.R07259
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07259

namespace NOTTKernel.R07259
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07259

namespace NOTTKernel.R07259
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 19, 98646235412530254129929166341654910677458558900426027796558722067446311997383836277825328586462067707926508305790424350581327440467920083948315189104569892343096210170832509015860941771068159042374130124577862313301988989753696760941606302909628431150080395150771955846910426881393790767849382830601593068169953764449665701276410002211914601090363721168427238892250485234863557754570004288826399173882398046201364012117779111312795423402306629945766204366827284654669971891131469807298125894838355938390161259824017628479853786392807481252043334967222833485116585878249417378696298780934985688591248571561255245018211034779970973518513918443540)] 16 11930216981575988502079128241577699680411033408641025)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(9007199254740992, 16, 41583156625863905835326306666766883236279774400295942472452444374872221984630568057702159852463267609769955540650319663704201352042170763340655468783696857377324337800979317643186469732664849122189296175019485179647531541939694469835584112563220518037225192861283104728519832944671547226321668762455534624828336193842455656031581026610243420385915965200961690188441852941880078324744948892662844667524615360786082292892002825219835874830920836528481294078832675854229936543195028440492168968002093479318461298310835676509048171910636881700280812591316451885076)] 2 260191),(Sparse.frame 127 [(2251799813685248, 19, 98646235412530254129929166341654910677458558900426027796558722067446311997383836277825328586462067707926508305790424350581327440467920083948315189104569892343096210170832509015860941771068159042374130124577862313301988989753696760941606302909628431150080395150771955846910426881393790767849382830601593068169953764449665701276410002211914601090363721168427238892250485234863557754570004288826399173882398046201364012117779111312795423402306629945766204366827284654669971891131469807298125894838355938390161259824017628479853786392807481252043334967222833485116585878249417378696298780934985688591248571561255245018211034779970973518513918443540)] 13 1388860049375331553406911930252995770472455)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 130 :=
  Sparse.segment view sB000P00000_1 96 [] [] 34 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07259

namespace NOTTKernel.R07259
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R07259

namespace NOTTKernel.R07259
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07259

namespace NOTTKernel.R07259
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07259

namespace NOTTKernel.R07259
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB012))
end NOTTKernel.R07259

namespace NOTTKernel.R07259
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,47,95],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07259
