import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10625
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,31,31],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002857439466,[],[[217459767748500000,0,5,6],[333054165887800000,0,6,7],[382524735160000000,0,7,8],[303432616550000,7,7,8],[3196350251910000000,32,8,200,1849,9245,3],[3174932740000000,1,0],[3174932740000000,1,1],[3174932740000000,1,2],[3174932740000000,1,3],[3174932740000000,1,4],[3174932740000000,1,5],[3174932740000000,1,6],[3174932740000000,1,7],[3174932740000000,1,8]]⟩
def wire : List Int := (([9,7,-9031666120942,24,0,0,0,642127489847,0,0,1,1,0,641809996573,0,1,0,317493274,2,1,0,641809996573,0,1,0,317493274,3,2,1,641492503299,0,2,2,634986548,1,634986548,5,2,1,641492503299,0,1,1,634986548,7,3,1,641175010025] ++ [0,2,5,952479822,3,952479822,15,4,1,640857516751,0,1,7,1269973096,31,5,1,648081841162,0,1,15,-36121622055,47,5,1,640540023477,0,1,15,1587466370,63,6,1,647764347888,0,2,47,-43345946466,31,1904959644,95,6,1,647764347888,0,1,31,2176502637129]) ++ ([127,7,1,647446854614,0,2,95,2222452918,63,2222452918,159,6,1,609879268549,0,1,31,3559757094556,191,7,1,609561775275,0,2,159,2222452918,63,3597959667169,223,7,1,609561775275,0,2,159,2176820130403,95,267418008291,255,8,1,609244282001,0,3,223,2539946192,191,2539946192] ++ ([127,305620580904,287,6,1,38837559161,0,1,31,7480713043606,319,7,1,38520065887,0,2,287,2222452918,63,8089957325607,351,7,1,38520065887,0,2,287,2176820130403,95,8089957325607,383,8,1,38202572613,0,3,351,2539946192,319,2539946192,127,8699201607608,415,7,1,634986548,0,2] ++ [287,3597959667169,159,4264709974007,447,8,1,317493274,0,3,415,2539946192,319,3636162239782,191,4873954256008,479,8,1,317493274,0,3,415,2177137623677,351,305620580904,223,4873954256008,511,9,1,0,0,4,479,2857439466,447,2857439466,383,343823153517,255,5483198538009])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511],24,511,-9031666120942,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,642127489847,0,5752458024475,[],[0,1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] [⟨1,641809996573,0,5752140531201,[(0, 317493274)],[1,3,5,7,15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩]) (HAppend.hAppend [⟨2,641809996573,0,5752140531201,[(0, 317493274)],[2,3,7,15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend [⟨3,641492503299,0,5751505544653,[(2, 634986548),(1, 634986548)],[3,7,15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,641492503299,0,5751505544653,[(1, 634986548)],[5,7,15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,641175010025,0,5750553064831,[(5, 952479822),(3, 952479822)],[7,15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,640857516751,0,5749283091735,[(7, 1269973096)],[15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,648081841162,0,5792946531475,[(15, -36121622055)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨8,640540023477,0,5747695625365,[(15, 1587466370)],[47,63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,647764347888,0,5791041571831,[(47, -43345946466),(31, 1904959644)],[63,127,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨10,647764347888,0,5144229703765,[(31, 2176502637129)],[95,127,223,255,351,383,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨11,647446854614,0,5788819118913,[(95, 2222452918),(63, 2222452918)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,609879268549,0,4270107359665,[(31, 3559757094556)],[159,191,223,255,415,447,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,609561775275,0,4876811695474,[(159, 2222452918),(63, 3597959667169)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,609561775275,0,4876811695474,[(159, 2176820130403),(95, 267418008291)],[223,255,479,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,609244282001,0,5483198538009,[(223, 2539946192),(191, 2539946192),(127, 305620580904)],[255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,38837559161,0,348585552627,[(31, 7480713043606)],[287,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,38520065887,0,346363099709,[(287, 2222452918),(63, 8089957325607)],[319,383,447,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,38520065887,0,308478020370,[(287, 2176820130403),(95, 8089957325607)],[351,383,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,38202572613,0,343823153517,[(351, 2539946192),(319, 2539946192),(127, 8699201607608)],[383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,634986548,0,5397385658,[(287, 3597959667169),(159, 4264709974007)],[415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨21,317493274,0,2857439466,[(415, 2539946192),(319, 3636162239782),(191, 4873954256008)],[447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨22,317493274,0,2857439466,[(415, 2177137623677),(351, 305620580904),(223, 4873954256008)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,0,0,0,[(479, 2857439466),(447, 2857439466),(383, 343823153517),(255, 5483198538009)],[511]⟩]))))))).toArray,[3,5,7,15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479]⟩
def initial : Sparse.Cells := [(23, 90, 27621665816454),(22, 18, 22000136538294),(21, 24, 19004855729376),(20, 6, 2321742476472),(19, 24, -1932145334100),(18, 6, 5384302548693),(17, 9, -10604160544290),(16, 3, -4751699299953),(15, 24, -151419714171312),(14, 6, -29846183250405),(13, 9, -49319014342068),(12, 3, -16514567147103),(11, 9, -75043200999855),(10, 3, -20664330519384),(9, 6, -54398872556733),(8, 3, -27080711165496),(7, 3, -27193838430771),(6, 3, -27085473564606),(5, 3, -27089283483894),(4, 1, -9030713641120),(3, 2, -18061427282240),(2, 1, -9031348627668),(1, 1, -9031348627668),(0, 1, -9031666120942)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,71,[52,53,57,58,62,63,67,68]⟩]
def batchB001 : List Choice := [⟨5,62,[43,44,48,49,53,54,58,59]⟩]
def batchB002 : List Choice := [⟨7,52,[34,35,39,40,44,45,46,48,49]⟩,⟨15,42,[26,27,31,32,33,35,36,37,39,40,41]⟩]
def batchB004 : List Choice := [⟨31,40,[15,16,22,23,24,25,27,28,29,30,34,35,36,37]⟩,⟨47,14,[11,12,13]⟩,⟨63,11,[7,8,9,10]⟩,⟨95,4,[]⟩,⟨127,3,[2]⟩,⟨159,2,[1]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,1,[]⟩]
def hB013P00000_1 : List Nat := (steps [(8,69,0,29785842566894846855857568310264304626338933606409327740248649)])
def hB013P00000_2 : List Nat := (steps [(128,76,0,110701618963413116942948970887743250949201779352899716543261823163307182686463670285371272453186359726897828162399360865145308403704040507058353635351005774050)])
def hB013P00000_3 : List Nat := [194,195,196,197,198,199,201,202,203,204,205,206,208,209,210,211,212,213,215,216,217,218,219,221,222,223]
def batchB013 : List Choice := [⟨287,225,(HAppend.hAppend hB013P00000_1 (HAppend.hAppend hB013P00000_2 hB013P00000_3))⟩]
def batchB014 : List Choice := [⟨319,63,(steps [(8,52,0,13227533168009946756486062652528007614696821321)])⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB004 (HAppend.hAppend batchB013 batchB014)))⟩
end NOTTKernel.R10625

namespace NOTTKernel.R10625
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10625

namespace NOTTKernel.R10625
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10625

namespace NOTTKernel.R10625
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10625

namespace NOTTKernel.R10625
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10625

namespace NOTTKernel.R10625
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10625

namespace NOTTKernel.R10625
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10625

namespace NOTTKernel.R10625
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10625

namespace NOTTKernel.R10625
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB013P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 8, 518541657519939391431308394582698763423319789443224713828359556547538788142444302907521316222239166348170767349565699702996281247258056927161042076191168300648351177513341833857753045903540406389639329846770162101648849118774440859441041925612686768153557827607)] 2 653599)]
theorem rootB013 : Sparse.beginGate view 287 = some sB013P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB013P00000_1 : Sparse.Jobs := [(Sparse.frame 118 [(4503599627370496, 2, 50967985208638651051034063633391341125605717804502550658680958300183)] 1 383),(Sparse.frame 122 [(4503599627370496, 4, 27332515048823581137849869987855378424599363896423205025806479429917356724894328820095647807035786650587765728818376709467130551525826583)] 1 383),(Sparse.frame 123 [(4503599627370496, 4, 28249216149844200839580409793024962608632919288363218037878576356364458642147960184988329970331080465019925011583057251154687874734882839)] 1 383),(Sparse.frame 126 [(1125899906842624, 8, 16564463225521227024178376439018289475054693935172332920480051662888416192048698060451155880347081579475068770475689263057272920216450282148999155759061738870258374134459456939803466453039189390857944929042081833469516103366480744985332851693591217855482070501572631)] 1 319),(Sparse.frame 127 [(562949953421312, 8, 518541657519939391431308394582698763423319789443224713828359556547538788142444302907521316222239166348170767349565699702996281247258056927161042076191168300648351177513341833857753045903540406389639329846770162101648849118774440859441041925612686768153557827607)] 1 319)]
theorem passB013P00000_1 : Sparse.Segment view sB013P00000_0 0 hB013P00000_1 sB013P00000_1 96 :=
  FilterStep.segment view sB013P00000_0 0 hB013P00000_1 sB013P00000_1 96 (by decide +kernel) (by decide +kernel)
def sB013P00000_2 : Sparse.Jobs := [(Sparse.frame 114 [(4503599627370496, 2, 36897507597344642598969161593422757937347007029656877389752128454679)] 1 383),(Sparse.frame 121 [(2251799813685248, 4, 125110569225880304679527532574743725578975783329058711157521106359051750639941006167801540795870961008900685969040485705097431856627735)] 1 383),(Sparse.frame 122 [(2251799813685248, 4, 129885054127029365626040760726668637703135999027130709719734571960948901351600466060417703094333695109557603273425194471077640067358743)] 1 383),(Sparse.frame 123 [(2251799813685248, 4, 134659539028178426572553988878593548911553393491968346484757964269586170959003177588339146484448721734714609901273766574331138627797015)] 1 383),(Sparse.frame 124 [(1125899906842624, 4, 1089328311947870996242712633481106202431717641376215912351332062741302604953228318701741911778716551645595332130408837143950837374999)] 1 383),(Sparse.frame 125 [(1125899906842624, 4, 1126628975238098034887347228418019304404008306336498779348985914091742981091749042978399917497778487354982900911710582356866519351319)] 1 383),(Sparse.frame 126 [(562949953421312, 4, 9093200301002539636968608001681982688503409655032580214723391515741454416192198366164088527183516081050679198842420711286660964375)] 1 383)]
theorem passB013P00000_2 : Sparse.Segment view sB013P00000_1 96 hB013P00000_2 sB013P00000_2 192 :=
  FilterStep.segment view sB013P00000_1 96 hB013P00000_2 sB013P00000_2 96 (by decide +kernel) (by decide +kernel)
theorem passB013P00000_3 : Sparse.Segment view sB013P00000_2 192 hB013P00000_3 [] 225 :=
  FilterStep.segment view sB013P00000_2 192 hB013P00000_3 [] 33 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R10625

namespace NOTTKernel.R10625
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 287 rootB013 (Sparse.join passB013P00000_1 (Sparse.join passB013P00000_2 passB013P00000_3))
end NOTTKernel.R10625

namespace NOTTKernel.R10625
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB014 : batchB014.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10625

namespace NOTTKernel.R10625
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB004 (Sparse.both passB013 passB014)))
end NOTTKernel.R10625

namespace NOTTKernel.R10625
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,31,31],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10625
