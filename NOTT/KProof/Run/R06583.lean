import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06583
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,31,63,15],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010694183750,[],[[107249748015200000,0,7,8],[26210047156330000,7,2,3],[143896920806400000,4,6,7],[22465238805170000,7,7,8],[2621004715633000000,27,9418],[11882426390000000,1,0],[11882426390000000,1,1],[11882426390000000,1,2],[11882426390000000,1,3],[11882426390000000,1,4],[11882426390000000,1,5],[11882426390000000,1,6],[11882426390000000,1,7],[11882426390000000,1,8]]⟩
def wire : List Int := (([9,6,-22461346638491,24,0,0,0,2631698899380,-15726028293798,0,1,1,0,3281961378812,-15726028293798,1,0,-650262479432,2,1,1,2630510656741,0,1,0,1188242639,3,2,1,3280773136173,0,2,2,-1300524958864,1,2376485278,5,2,1,8317698470,-15726028293798,1,1,6547287360684,7,3,1,7129455831] ++ [0,2,5,3564727917,3,9820931041026,9,2,1,5901777851806,-15726028293798,1,1,-5239632945988,11,3,1,5900589609167,0,2,9,3564727917,3,-7859449418982,13,3,1,2628134171464,-15726028293798,2,9,9820931041026,5,-7859449418982,15,4,1,3185319439328,0,3,13,-2228741071456,11,10861080679356,7,-12712759933988,23,4]) ++ ([1,5941213192,0,1,7,4752970556,31,5,1,3288888155037,0,2,23,-16414734709225,15,-517843578545,63,6,1,3392456870746,0,1,31,-621412294254,95,6,1,1743973745987,0,1,31,9269486454300,127,7,1,1847542461696,0,2,95,-724981009963,63,10814400863350,191,7,1,1920583486805,0,1] ++ ([63,10303113687587,255,8,1,375669077755,0,2,191,12359315272400,127,11774987071528,271,5,1,2809650361573,0,1,15,2950842868927,287,6,1,2913219077282,0,2,271,-621412294254,31,3326511946682,319,7,1,3016787792991,0,2,287,-724981009963,63,3702181024437,351,7,1,1368304668232,0,2,287,10814400863350] ++ [95,3702181024437,383,8,1,1471873383941,0,3,351,-828549725672,319,12359315272400,127,4077850102192,447,8,1,1544914409050,0,2,319,11774987071528,191,3005352622040,511,9,1,0,0,3,447,13904229681450,383,13246860455469,255,3381021699795])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,95,127,191,255,271,287,319,351,383,447,511],24,511,-22461346638491,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2631698899380,-15726028293798,13191122086160,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩] [⟨1,3281961378812,-15726028293798,13841384565592,[(0, -650262479432)],[1,3,5,7,9,11,13,15,23,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩]) (HAppend.hAppend [⟨2,2630510656741,0,15810938559153,[(0, 1188242639)],[2,3,7,11,15,23,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩] (HAppend.hAppend [⟨3,3280773136173,0,17111463518017,[(2, -1300524958864),(1, 2376485278)],[3,7,11,15,23,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,8317698470,-15726028293798,7294097204908,[(1, 6547287360684)],[5,7,13,15,23,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,7129455831,0,7290532476991,[(5, 3564727917),(3, 9820931041026)],[7,15,23,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,5901777851806,-15726028293798,30774860606685,[(1, -5239632945988)],[9,11,13,15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,5900589609167,0,34043751316471,[(9, 3564727917),(3, -7859449418982)],[11,15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,2628134171464,-15726028293798,20953929565659,[(9, 9820931041026),(5, -7859449418982)],[13,15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3185319439328,0,23182670637115,[(13, -2228741071456),(11, 10861080679356),(7, -12712759933988)],[15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,5941213192,0,7285779506435,[(7, 4752970556)],[23,31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,3288888155037,0,23700514215660,[(23, -16414734709225),(15, -517843578545)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,3392456870746,0,25970409634673,[(31, -621412294254)],[63,127,191,255,319,383,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,1743973745987,0,14431027761360,[(31, 9269486454300)],[95,127,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,1847542461696,0,15156008771323,[(95, -724981009963),(63, 10814400863350)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,1920583486805,0,15740336972195,[(63, 10303113687587)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,375669077755,0,3381021699795,[(191, 12359315272400),(127, 11774987071528)],[255,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,2809650361573,0,22611299298893,[(15, 2950842868927)],[271,287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,2913219077282,0,23232711593147,[(271, -621412294254),(31, 3326511946682)],[287,319,351,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,3016787792991,0,25606175727869,[(287, -724981009963),(63, 3702181024437)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,1368304668232,0,12418310729797,[(287, 10814400863350),(95, 3702181024437)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨21,1471873383941,0,13246860455469,[(351, -828549725672),(319, 12359315272400),(127, 4077850102192)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨22,1544914409050,0,13904229681450,[(319, 11774987071528),(191, 3005352622040)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨23,0,0,0,[(447, 13904229681450),(383, 13246860455469),(255, 3381021699795)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,63,95,127,191,255,271,287,319,351,383,447]⟩
def initial : Sparse.Cells := [(23, 156, 182812517550266),(22, 41, -474104035975905),(21, 82, -964026239956828),(20, 30, -354009690482945),(19, 30, -682057832309986),(18, 19, -417318239171840),(17, 8, -164085162250448),(16, 33, -146946896898144),(15, 11, -178354694654199),(14, 22, -363594385813961),(13, 11, -182889058983562),(12, 11, -291688945217656),(11, 11, -284853409980862),(10, 3, -43774552022963),(9, 8, -187691905201864),(8, 2, -74406138786702),(7, 3, -90936492161319),(6, 1, -44077270357709),(5, 3, -43788810934631),(4, 1, -32290350051037),(3, 2, -46869915987361),(2, 1, -22460158395852),(1, 1, -38837637411721),(0, 1, -38187374932289)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,17,[]⟩,⟨3,8,[]⟩,⟨5,42,[40,41]⟩,⟨7,7,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,2,[]⟩,⟨15,0,[]⟩,⟨23,3,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨95,3,[]⟩]
def batchB012 : List Choice := [⟨127,2,[]⟩,⟨191,2,[]⟩,⟨255,2,[1]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB012)⟩
end NOTTKernel.R06583

namespace NOTTKernel.R06583
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06583

namespace NOTTKernel.R06583
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06583

namespace NOTTKernel.R06583
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06583

namespace NOTTKernel.R06583
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06583

namespace NOTTKernel.R06583
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06583

namespace NOTTKernel.R06583
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB012)
end NOTTKernel.R06583

namespace NOTTKernel.R06583
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,31,63,15],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06583
