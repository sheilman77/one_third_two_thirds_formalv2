import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06785
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,3,5,31],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006671158087,[],[[795746258772900000,0,0,1],[5142248588960000,7,0,1],[7641562766870000,7,3,4],[249931417791000000000,5,4,6],[25711242944800000000,25,6,20,157],[9530225840000000,1,0],[9530225840000000,1,1],[9530225840000000,1,2],[9530225840000000,1,3],[9530225840000000,1,4],[9530225840000000,1,5],[9530225840000000,1,6]]⟩
def wire : List Int := (([7,1,-6301935149898,19,0,0,0,648706605661,0,0,1,1,1,5718135503,0,1,0,642988470158,2,1,1,1161978441973,0,1,0,7444190751417,3,2,1,958852432177,0,2,2,406252019592,1,-1906268593348,5,2,1,4765112919,0,1,1,1906045168,7,3,1,957899409593] ++ [0,2,5,-2859402890022,3,2859067752,11,3,1,3812090336,0,1,3,2865121025523,15,4,1,2859067752,0,2,11,3812090336,7,3820161367364,19,3,1,1222192850698,0,1,3,-790021255563,23,4,1,1221239828114,0,2,19,3812090336,7,-1053361674084,27,4,1,267152508857,0,2]) ++ ([19,3820161367364,11,-1053361674084,31,5,1,266199486273,0,3,27,4765112920,23,4775201709205,15,-1316702092605,37,3,1,3812090335,0,1,5,2859067752,39,4,1,956946387009,0,2,37,-3812537186696,7,3812090336,47,5,1,1906045168,0,2,39,4775201709205,15,4765112920,55,5,1,1220286805530] ++ [0,2,39,-1316702092605,23,4765112920,63,6,1,265246463689,0,3,55,5730242051046,47,-1580042511126,31,5718135504,95,6,1,953022584,0,1,31,1591478782134,127,7,1,0,0,2,95,6671158088,63,1856725245823]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,19,23,27,31,37,39,47,55,63,95,127],19,127,-6301935149898,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,648706605661,0,1887100840284,[],[0,1,2,3,5,7,11,15,19,23,27,31,37,39,47,55,63,95,127]⟩] [⟨1,5718135503,0,1244112370126,[(0, 642988470158)],[1,3,5,7,11,15,19,23,27,31,37,39,47,55,63,95,127]⟩]) (HAppend.hAppend [⟨2,1161978441973,0,3556632983068,[(0, 7444190751417)],[2,3,7,11,15,19,23,27,31,39,47,55,63,95,127]⟩] [⟨3,958852432177,0,3150380963476,[(2, 406252019592),(1, -1906268593348)],[3,7,11,15,19,23,27,31,39,47,55,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4765112919,0,1242206324958,[(1, 1906045168)],[5,7,15,23,31,37,39,47,55,63,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,957899409593,0,4101609214981,[(5, -2859402890022),(3, 2859067752)],[7,15,23,31,39,47,55,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,3812090336,0,285259937953,[(3, 2865121025523)],[11,15,27,31,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,2859067752,0,281447847617,[(11, 3812090336),(7, 3820161367364)],[15,31,47,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨8,1222192850698,0,5423076420506,[(3, -790021255563)],[19,23,27,31,55,63,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨9,1221239828114,0,6373351649427,[(19, 3812090336),(7, -1053361674084)],[23,31,55,63,95,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,267152508857,0,1602915053142,[(19, 3820161367364),(11, -1053361674084)],[27,31,63,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨11,266199486273,0,1598149940222,[(27, 4765112920),(23, 4775201709205),(15, -1316702092605)],[31,63,95,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,3812090335,0,1239347257206,[(5, 2859067752)],[37,39,47,55,63,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨13,956946387009,0,5051884443902,[(37, -3812537186696),(7, 3812090336)],[39,47,55,63,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,1906045168,0,276682734697,[(39, 4775201709205),(15, 4765112920)],[47,63,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,1220286805530,0,7586967296869,[(39, -1316702092605),(23, 4765112920)],[55,63,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,265246463689,0,1856725245823,[(55, 5730242051046),(47, -1580042511126),(31, 5718135504)],[63,127]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨17,953022584,0,6671158088,[(31, 1591478782134)],[95,127]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,0,0,0,[(95, 6671158088),(63, 1856725245823)],[127]⟩]))))))).toArray,[1,2,3,5,7,11,15,19,23,27,31,37,39,47,55,63,95]⟩
def initial : Sparse.Cells := [(18, 46, 29193956433690),(17, 14, 8620210702098),(16, 32, -38934858347976),(15, 9, -54502342375145),(14, 9, -8203873481389),(13, 4, -23982715523575),(12, 1, -5654181566820),(11, 14, -13660492247778),(10, 4, -2349616377474),(9, 5, -25276644045750),(8, 2, -7596750163103),(7, 5, -3345790359234),(6, 2, -286465600931),(5, 3, -14527433041067),(4, 1, -5657040634572),(3, 2, -6016707651977),(2, 1, 1142255601519),(1, 1, -5658946679740),(0, 1, -6301935149898)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,108,[]⟩]
def batchB001 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,29,[]⟩,⟨7,6,[]⟩,⟨11,8,[]⟩,⟨15,4,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨37,6,[]⟩,⟨39,2,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R06785

namespace NOTTKernel.R06785
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06785

namespace NOTTKernel.R06785
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06785

namespace NOTTKernel.R06785
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06785

namespace NOTTKernel.R06785
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 17, 12925242995600976720911748404022136108612889970378234097317976101351876172682435604407589906999309107880075185534467779223314363061267262993538708941672812478138039952329502724936718449101250364835669197120397785868450961900667453567547153034235277994903488517789738637767719826421696751137827095563423693385974919721413974122647985710239867572053288965984506457215959180074215700406312421441072294822066252195819350144213152397698677249884141072555960941676407729402066573183891069318197282759842224595026975092483593836434010600188307456278099026653675538)] 9 14551691705632587985786509313)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(562949953421312, 6, 3796398767811066141895007749590956695729552262302346900078057519879242439973641845147665603446788303636523713082181377659870080117624371004687204131169569950057084030334654958819572748754939922)] 2 96271),(Sparse.frame 126 [(1125899906842624, 8, 69871416871200596137817450712251634719959889653483126223145886631142386572547505726071730491082392160231563319165261741135494869334102380504455075815462167375305111836236673278741363408677389957117899869721326437466605671464064935385240774988461060781508944556050)] 1 47),(Sparse.frame 127 [(562949953421312, 17, 12925242995600976720911748404022136108612889970378234097317976101351876172682435604407589906999309107880075185534467779223314363061267262993538708941672812478138039952329502724936718449101250364835669197120397785868450961900667453567547153034235277994903488517789738637767719826421696751137827095563423693385974919721413974122647985710239867572053288965984506457215959180074215700406312421441072294822066252195819350144213152397698677249884141072555960941676407729402066573183891069318197282759842224595026975092483593836434010600188307456278099026653675538)] 4 403890579471)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 108 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 12 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06785

namespace NOTTKernel.R06785
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R06785

namespace NOTTKernel.R06785
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06785

namespace NOTTKernel.R06785
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R06785

namespace NOTTKernel.R06785
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,3,5,31],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06785
