import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07260
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,47,127],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001315982034,[],[[859020732245300000,0,0,1],[114071460079400000,0,7,8],[13453903837650000000,26,8,20,177],[1462202260000000,1,0],[1462202260000000,1,1],[1462202260000000,1,2],[1462202260000000,1,3],[1462202260000000,1,4],[1462202260000000,1,5],[1462202260000000,1,6],[1462202260000000,1,7],[1462202260000000,1,8]]⟩
def wire : List Int := (([9,1,-5636919280790,20,0,0,0,270394058787,0,0,1,1,1,270247838561,0,1,0,146220226,2,1,1,270247838561,0,1,0,8590353542679,3,2,1,270101618335,0,2,2,292440452,1,292440452,5,2,1,270101618335,0,1,1,292440452,7,3,1,269955398109] ++ [0,2,5,438660678,3,438660678,11,3,1,269955398109,0,1,3,438660678,15,4,1,269809177883,0,2,11,584880904,7,584880904,21,3,1,269955398109,0,1,5,438660678,23,4,1,269809177883,0,2,21,584880904,7,584880904,31,5,1,269662957657,0,2]) ++ ([23,731101130,15,731101130,47,5,1,269662957657,0,1,15,731101130,63,6,1,269516737431,0,2,47,877321356,31,877321356,95,6,1,269516737431,0,1,31,877321356,127,7,1,269370517205,0,2,95,1023541582,63,1023541582,175,6,1,269516737431,0,1,47,877321356] ++ [191,7,1,269370517205,0,2,175,1023541582,63,1023541582,255,8,1,269224296979,0,2,191,1169761808,127,1169761808,383,8,1,146220226,0,1,127,3294508976626,511,9,1,0,0,2,383,1315982034,255,2423018672811]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,383,511],20,511,-5636919280790,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,270394058787,0,2428282600947,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,383,511]⟩] [⟨1,270247838561,0,2428136380721,[(0, 146220226)],[1,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,383,511]⟩]) (HAppend.hAppend [⟨2,270247838561,0,2428136380721,[(0, 8590353542679)],[2,3,7,11,15,23,31,47,63,95,127,175,191,255,383,511]⟩] [⟨3,270101618335,0,2427843940269,[(2, 292440452),(1, 292440452)],[3,7,11,15,23,31,47,63,95,127,175,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,270101618335,0,2427843940269,[(1, 292440452)],[5,7,15,21,23,31,47,63,95,127,175,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,269955398109,0,2427405279591,[(5, 438660678),(3, 438660678)],[7,15,23,31,47,63,95,127,175,191,255,383,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,269955398109,0,2427405279591,[(3, 438660678)],[11,15,31,47,63,95,127,175,191,255,383,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,269809177883,0,2426820398687,[(11, 584880904),(7, 584880904)],[15,31,47,63,95,127,175,191,255,383,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,269955398109,0,2427405279591,[(5, 438660678)],[21,23,31,63,95,127,191,255,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,269809177883,0,2426820398687,[(21, 584880904),(7, 584880904)],[23,31,63,95,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,269662957657,0,2426089297557,[(23, 731101130),(15, 731101130)],[31,63,95,127,191,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,269662957657,0,2426089297557,[(15, 731101130)],[47,63,127,175,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,269516737431,0,2425211976201,[(47, 877321356),(31, 877321356)],[63,127,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,269516737431,0,2425211976201,[(31, 877321356)],[95,127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,269370517205,0,2424188434619,[(95, 1023541582),(63, 1023541582)],[127,255,383,511]⟩] (List.replicate 47 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,269516737431,0,2425211976201,[(47, 877321356)],[175,191,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨16,269370517205,0,2424188434619,[(175, 1023541582),(63, 1023541582)],[191,255,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,269224296979,0,2423018672811,[(191, 1169761808),(127, 1169761808)],[255,511]⟩] (List.replicate 127 (default : Site))) (HAppend.hAppend [⟨18,146220226,0,1315982034,[(127, 3294508976626)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨19,0,0,0,[(383, 1315982034),(255, 2423018672811)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,383]⟩
def initial : Sparse.Cells := [(19, 65, 9061024279567),(18, 23, 14940387409396),(17, 42, -107676414974673),(16, 19, -46892225917607),(15, 5, -10988828635314),(14, 23, -60833319053002),(13, 9, -24934015937037),(12, 14, -35922844572351),(11, 5, -10993215242094),(10, 9, -24941911829241),(9, 4, -13951620991667),(8, 1, -5636041959434),(7, 5, -10996870747744),(6, 2, -2681876596415),(5, 3, -8317918555849),(4, 1, -5636480620112),(3, 2, -2682753917771),(2, 1, 2953434261889),(1, 1, -5636773060564),(0, 1, -5636919280790)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,138,[]⟩]
def batchB001 : List Choice := [⟨2,0,[]⟩,⟨3,3,[]⟩,⟨5,57,[]⟩,⟨7,5,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,17,[]⟩,⟨23,5,[]⟩]
def batchB009 : List Choice := [⟨31,2,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB009))⟩
end NOTTKernel.R07260

namespace NOTTKernel.R07260
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07260

namespace NOTTKernel.R07260
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07260

namespace NOTTKernel.R07260
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07260

namespace NOTTKernel.R07260
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 18, 9401660666419301511049339617095352657745989422706799934154537380445490597946743925657359285978992063683148154578269941978158816515902740329499545196979656834084923639398599243875324694625304198850958180166835489809215765805667701887532710521678122761313504629454365107660310549456180151624866244485890196608542952954807639441493973989536862167847605126230251144676450564459245827677644165128540926805630525031886358058684023175631995065524617738440644582401368635678098114187741269740823416042630248202774714850428263763885519360676630449209306464682739260085436502392626573638431393349445693362329924298547219)] 16 11930216981575988502079128241577699680411033408641025)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(9007199254740992, 9, 86730856919845551513769039899162141506899462647018766381481883850550712452879532389391088441272954146241641086554543020379691476490659785693600248545888737043033926535439392158386347856537783194624275259396867642254520304497748587973777480866696407497266226304739930033362788872130353983667464853570418008928583699)] 2 194591),(Sparse.frame 126 [(9007199254740992, 15, 243578974515072597798216720561890414305309801302427046462757690926022908293181504189182209452654441380910482487833587343310423124839502587784758870309133316399118746689747073821845284866899243206297906911331069974254175253545157256359399701594702401319873943819482834977074782709320530490674085610471122893841596076566318443555351369342577261386726601922245879463748568047352560404703654425326739923321791054189687452049716849224859319343008522942864731667833536004958056434679210855561709646010443172917485379699423999492115)] 8 38548610119963121295652895),(Sparse.frame 127 [(2251799813685248, 18, 9401660666419301511049339617095352657745989422706799934154537380445490597946743925657359285978992063683148154578269941978158816515902740329499545196979656834084923639398599243875324694625304198850958180166835489809215765805667701887532710521678122761313504629454365107660310549456180151624866244485890196608542952954807639441493973989536862167847605126230251144676450564459245827677644165128540926805630525031886358058684023175631995065524617738440644582401368635678098114187741269740823416042630248202774714850428263763885519360676630449209306464682739260085436502392626573638431393349445693362329924298547219)] 13 1388860049375331553406911930252995770472455)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 138 :=
  Sparse.segment view sB000P00000_1 96 [] [] 42 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07260

namespace NOTTKernel.R07260
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R07260

namespace NOTTKernel.R07260
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07260

namespace NOTTKernel.R07260
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07260

namespace NOTTKernel.R07260
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB009))
end NOTTKernel.R07260

namespace NOTTKernel.R07260
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,47,127],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07260
