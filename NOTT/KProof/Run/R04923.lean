import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04923
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,23,39],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10024689806360,[],[[132998187396300000,4,3,4],[43350090630180000,7,4,5],[25038969696230000000,1,7],[1834198319191000000000,5,5,7],[30862257950000000,1,0],[30862257950000000,1,1],[30862257950000000,1,2],[30862257950000000,1,3],[30862257950000000,1,4],[30862257950000000,1,5],[30862257950000000,1,6]]⟩
def wire : List Int := (([8,2,-21590832617396,28,0,0,0,2525500550185,0,0,1,1,0,2619237004815,0,1,0,-93736454630,2,1,1,2522414324390,0,1,0,3086225795,3,2,1,5527815600825,0,2,2,-6010802552870,1,-5817157192020,5,2,1,2616150779020,0,1,1,6172451590,7,3,1,5621552055455] ++ ([0,2,5,-9016203829305,3,-281209363890,9,2,1,1189346224633,0,1,1,2859781560364,11,3,1,4097924820643,0,2,9,-8725735788030,3,4289672340546,13,3,1,1186259998838,0,2,9,9258677385,5,4289672340546,15,4,1,4191661275273,0,3,13,-12021605105740,11,-374945818520,7,5719563120728,23,4] ++ [1,1439149457568,0,1,7,16729610391548,31,5,1,9258677386,0,2,23,7149453900910,15,20912012989435,35,3,1,6191341799666,0,1,3,-1990578596523,39,4,1,6285078254296,0,2,35,-374945818520,7,-2654104795364,43,4,1,4761451019484,0,2,35,5719563120728,11,-2654104795364,47,5,1,4855187474114])) ++ ([0,3,43,-468682273150,39,7149453900910,15,-3317630994205,55,5,1,2102675656409,0,2,39,20912012989435,23,-3317630994205,63,6,1,672784876227,0,3,55,8579344681092,47,25094415587322,31,-3981157193046,87,5,1,1436063231773,0,1,23,15431128975,95,6,1,6172451591,0,2,87,8579344681092,31,18517354770] ++ ([119,6,1,2099589430614,0,2,87,-3981157193046,55,18517354770,127,7,1,669698650432,0,3,119,10009235461274,95,-4644683391887,63,21603580565,167,5,1,5615379603864,0,1,39,3348493252160,175,6,1,4185488823682,0,2,167,8579344681092,47,4018191902592,183,6,1,1432977005977,0,2,167,25094415587322] ++ [55,4018191902592,191,7,1,3086225795,0,3,183,10009235461274,175,29276818185209,63,4687890553024,247,7,1,1429890780182,0,2,183,21603580565,119,4687890553024,255,8,1,0,0,3,247,11439126241456,191,24689806360,127,5357589203456])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,167,175,183,191,247,255],28,255,-21590832617396,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2525500550185,0,12397134833152,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,167,175,183,191,247,255]⟩] (HAppend.hAppend [⟨1,2619237004815,0,12490871287782,[(0, -93736454630)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,167,175,183,191,247,255]⟩] [⟨2,2522414324390,0,18318475542036,[(0, 3086225795)],[2,3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,167,175,183,191,247,255]⟩])) (HAppend.hAppend [⟨3,5527815600825,0,24329278094906,[(2, -6010802552870),(1, -5817157192020)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,167,175,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2616150779020,0,13911503390579,[(1, 6172451590)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,167,175,183,191,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5621552055455,0,24610487458796,[(5, -9016203829305),(3, -281209363890)],[7,15,23,31,39,47,55,63,87,95,119,127,167,175,183,191,247,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,1189346224633,0,9631089727418,[(1, 2859781560364)],[9,11,13,15,31,43,47,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,4097924820643,0,21268490337253,[(9, -8725735788030),(3, 4289672340546)],[11,15,31,43,47,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,1186259998838,0,9621831050033,[(9, 9258677385),(5, 4289672340546)],[13,15,31,47,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4191661275273,0,21643436155773,[(13, -12021605105740),(11, -374945818520),(7, 5719563120728)],[15,31,47,63,95,127,175,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,1439149457568,0,7880877067248,[(7, 16729610391548)],[23,31,55,63,87,95,119,127,183,191,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,9258677386,0,731423166338,[(23, 7149453900910),(15, 20912012989435)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,6191341799666,0,33828992211391,[(3, -1990578596523)],[35,39,43,47,55,63,119,127,167,175,183,191,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,6285078254296,0,34203938029911,[(35, -374945818520),(7, -2654104795364)],[39,47,55,63,119,127,167,175,183,191,247,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,4761451019484,0,29338313673556,[(35, 5719563120728),(11, -2654104795364)],[43,47,63,127,175,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨15,4855187474114,0,29806995946706,[(43, -468682273150),(39, 7149453900910),(15, -3317630994205)],[47,63,127,175,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨16,2102675656409,0,13291925040476,[(39, 20912012989435),(23, -3317630994205)],[55,63,119,127,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,672784876227,0,4712580359384,[(55, 8579344681092),(47, 25094415587322),(31, -3981157193046)],[63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨18,1436063231773,0,9292250492661,[(23, 15431128975)],[87,95,119,127,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,6172451591,0,712905811569,[(87, 8579344681092),(31, 18517354770)],[95,127,255]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨20,2099589430614,0,15366824664730,[(87, -3981157193046),(55, 18517354770)],[119,127,247,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,669698650432,0,5357589203456,[(119, 10009235461274),(95, -4644683391887),(63, 21603580565)],[127,255]⟩] (HAppend.hAppend (List.replicate 39 (default : Site)) [⟨22,5615379603864,0,35128340854956,[(39, 3348493252160)],[167,175,183,191,247,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,4185488823682,0,29301507991569,[(167, 8579344681092),(47, 4018191902592)],[175,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,1432977005977,0,10033925267634,[(167, 25094415587322),(55, 4018191902592)],[183,191,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,3086225795,0,24689806360,[(183, 10009235461274),(175, 29276818185209),(63, 4687890553024)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 55 (default : Site)) [⟨26,1429890780182,0,11439126241456,[(183, 21603580565),(119, 4687890553024)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,0,0,0,[(247, 11439126241456),(191, 24689806360),(127, 5357589203456)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,167,175,183,191,247]⟩
def initial : Sparse.Cells := [(27, 159, 373183229877618),(26, 24, -167285161442559),(25, 73, 244801277722249),(24, 13, -75503077450154),(23, 23, -503790845528884),(22, 5, -137408466549933),(21, 62, -312844802675568),(20, 11, -143629726623014),(19, 14, -62246802104085),(18, 3, -36122169824469),(17, 37, -152843629016970),(16, 8, -95712224057567),(15, 18, -481606556631067),(14, 5, -129676074373316),(13, 5, -154150932810733),(12, 2, -59081432401563),(11, 11, -52066357225362),(10, 3, -36168463211394),(9, 8, -204642359632178),(8, 2, -36204253114167),(7, 3, -74071453827117),(6, 1, -18824787511662),(5, 3, -86357294386038),(4, 1, -21678396620436),(3, 2, -55100275208517),(2, 1, -21587746391601),(1, 1, -21684569072026),(0, 1, -21590832617396)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,11,[]⟩,⟨3,10,[]⟩,⟨5,18,[]⟩,⟨7,12,[]⟩,⟨9,25,[]⟩,⟨11,6,[]⟩]
def batchB006 : List Choice := [⟨13,13,[]⟩,⟨15,8,[]⟩,⟨23,15,[8]⟩,⟨31,21,[1,2,3,13,18]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,2,[]⟩,⟨95,3,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB006)⟩
end NOTTKernel.R04923

namespace NOTTKernel.R04923
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04923

namespace NOTTKernel.R04923
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04923

namespace NOTTKernel.R04923
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04923

namespace NOTTKernel.R04923
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04923

namespace NOTTKernel.R04923
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04923

namespace NOTTKernel.R04923
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB006)
end NOTTKernel.R04923

namespace NOTTKernel.R04923
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,23,39],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04923
