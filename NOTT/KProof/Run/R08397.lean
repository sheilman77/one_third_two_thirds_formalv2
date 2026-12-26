import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08397
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,31,15,223],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10027065400092,[],[[75175097413500000,3,5,6,5],[46241245129320000,7,6,7],[25616804855830000000,1,8],[2065451294026000000000,5,7,8],[30072666770000000,1,0],[30072666770000000,1,1],[30072666770000000,1,2],[30072666770000000,1,3],[30072666770000000,1,4],[30072666770000000,1,5],[30072666770000000,1,6],[30072666770000000,1,7]]⟩
def wire : List Int := (([9,7,-24807490190824,27,0,0,0,2585738618997,0,0,1,1,0,2582731352320,0,1,0,3007266677,2,1,0,2582731352320,0,1,0,3007266677,3,2,1,2579724085643,0,2,2,6014533354,1,6014533354,5,2,1,2649636926238,0,1,1,-133811147836,7,3,1,2646629659561] ++ ([0,2,5,9021800031,3,-200716721754,11,3,1,2576716818966,0,1,3,9021800031,15,4,1,5858399834600,0,2,11,-13126732062536,7,-12847080700156,21,3,1,2646629659561,0,1,5,9021800031,23,4,1,2643622392884,0,2,21,12029066708,7,12029066708,31,5,1,5855392567923,0,2] ++ [23,-16058850875195,15,15036333385,37,3,1,1824965844832,0,1,5,2474013244218,39,4,1,1821958578155,0,2,37,12029066708,7,3298684325624,47,5,1,5033728753194,0,2,39,-16058850875195,15,4123355407030,53,4,1,1821958578155,0,2,37,12029066708,21,3298684325624,55,5,1,1818951311478,0,3])) ++ ([53,15036333385,39,15036333385,23,4123355407030,63,6,1,5030721486517,0,3,55,-19270621050234,47,18043600062,31,4948026488436,95,6,1,830685614760,0,1,31,30148241718978,127,7,1,6014533354,0,2,95,5772697569842,63,35172948672141,143,5,1,6348614492803,0,1,15,-2451073291015,159,6,1,6345607226126] ++ ([0,2,143,18043600062,31,-2941287949218,175,6,1,5523943411397,0,2,143,4948026488436,47,-2941287949218,191,7,1,5520936144720,0,3,175,21050866739,159,5772697569842,63,-3431502607421,223,7,1,1320900272963,0,2,159,35172948672141,95,-3431502607421,255,8,1,496229191557,0,3,223,6597368651248,191,40197655625304] ++ [127,-3921717265624,479,8,1,824671081406,0,1,223,3969833532456,511,9,1,0,0,2,479,7422039732654,255,4466062724013])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,143,159,175,191,223,255,479,511],27,511,-24807490190824,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2585738618997,0,18816947843448,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,143,159,175,191,223,255,479,511]⟩] (HAppend.hAppend [⟨1,2582731352320,0,18813940576771,[(0, 3007266677)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,143,159,175,191,223,255,479,511]⟩] [⟨2,2582731352320,0,19565691550905,[(0, 3007266677)],[2,3,7,11,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,479,511]⟩])) (HAppend.hAppend [⟨3,2579724085643,0,19559677017551,[(2, 6014533354),(1, 6014533354)],[3,7,11,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2649636926238,0,18947751724607,[(1, -133811147836)],[5,7,15,21,23,31,37,39,47,53,55,63,95,127,143,159,175,191,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2646629659561,0,19760393739305,[(5, 9021800031),(3, -200716721754)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,479,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,2576716818966,0,23353589018058,[(3, 9021800031)],[11,15,31,47,63,95,127,143,159,175,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,5858399834600,0,36480321080594,[(11, -13126732062536),(7, -12847080700156)],[15,31,47,63,95,127,143,159,175,191,223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,2646629659561,0,19760393739305,[(5, 9021800031)],[21,23,31,53,55,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,2643622392884,0,20406433872014,[(21, 12029066708),(7, 12029066708)],[23,31,55,63,95,127,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,5855392567923,0,36465284747209,[(23, -16058850875195),(15, 15036333385)],[31,63,95,127,159,191,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨11,1824965844832,0,16473738480389,[(5, 2474013244218)],[37,39,47,53,55,63,127,175,191,255,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,1821958578155,0,16461709413681,[(37, 12029066708),(7, 3298684325624)],[39,47,55,63,127,175,191,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,5033728753194,0,35735337730592,[(39, -16058850875195),(15, 4123355407030)],[47,63,127,175,191,255,511]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,1821958578155,0,16461709413681,[(37, 12029066708),(21, 3298684325624)],[53,55,63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,1818951311478,0,16446673080296,[(53, 15036333385),(39, 15036333385),(23, 4123355407030)],[55,63,127,191,255,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,5030721486517,0,35717294130530,[(55, -19270621050234),(47, 18043600062),(31, 4948026488436)],[63,127,191,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,830685614760,0,6317043028231,[(31, 30148241718978)],[95,127,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,6014533354,0,544345458389,[(95, 5772697569842),(63, 35172948672141)],[127,255,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,6348614492803,0,46254423647464,[(15, -2451073291015)],[143,159,175,191,223,255,479,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,6345607226126,0,46236380047402,[(143, 18043600062),(31, -2941287949218)],[159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,5523943411397,0,44684769216056,[(143, 4948026488436),(47, -2941287949218)],[175,191,255,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,5520936144720,0,44663718349317,[(175, 21050866739),(159, 5772697569842),(63, -3431502607421)],[191,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,1320900272963,0,11063431375261,[(159, 35172948672141),(95, -3431502607421)],[223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,496229191557,0,4466062724013,[(223, 6597368651248),(191, 40197655625304),(127, -3921717265624)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 223 (default : Site)) [⟨25,824671081406,0,7422039732654,[(223, 3969833532456)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,0,0,0,[(479, 7422039732654),(255, 4466062724013)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,143,159,175,191,223,255,479]⟩
def initial : Sparse.Cells := [(26, 139, 396604225426467),(25, 23, -110300401721624),(24, 116, -181865562688459),(23, 23, -201606572968112),(22, 56, -2156347007607872),(21, 14, -523691777110938),(20, 14, -581208244141968),(19, 5, -201556608359185),(18, 37, -81616637280115),(17, 9, -81936086769329),(16, 28, -1036477391459312),(15, 10, -214791839862352),(14, 2, -44082839707385),(13, 9, -320403709650971),(12, 4, -87483841281231),(11, 1, -22464280827765),(10, 9, -353270262240131),(9, 4, -99808798502166),(8, 1, -24929272271952),(7, 5, -189301241904110),(6, 2, -49578893181524),(5, 3, -74927642497046),(4, 1, -24938294071983),(3, 2, -49596936781586),(2, 1, -24804482924147),(1, 1, -24804482924147),(0, 1, -24807490190824)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,5,[]⟩,⟨5,8,[]⟩,⟨7,4,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,4,[]⟩,⟨23,2,[]⟩,⟨31,0,[]⟩,⟨37,4,[]⟩,⟨39,2,[]⟩,⟨47,0,[]⟩,⟨53,2,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨95,4,[]⟩,⟨127,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08397

namespace NOTTKernel.R08397
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08397

namespace NOTTKernel.R08397
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08397

namespace NOTTKernel.R08397
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08397

namespace NOTTKernel.R08397
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08397

namespace NOTTKernel.R08397
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08397

namespace NOTTKernel.R08397
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,31,15,223],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08397
