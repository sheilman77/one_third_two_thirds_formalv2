import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03594
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,15,21,31],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006828595136,[],[[443200800536400000,0,1,2],[168994063633700000,4,1,2],[74769505661000000,4,5,6],[144041566535200000,4,6,7],[1689940636337000000,27,8688],[8535743920000000,1,0],[8535743920000000,1,1],[8535743920000000,1,2],[8535743920000000,1,3],[8535743920000000,1,4],[8535743920000000,1,5],[8535743920000000,1,6],[8535743920000000,1,7]]⟩
def wire : List Int := (([8,6,-14693006724148,25,0,0,0,1819796909794,-10139643818022,0,1,1,0,1941971013728,-10139643818022,1,0,-122174103934,2,1,1,5975020740,0,1,0,1813821889054,3,2,1,128149124674,0,2,2,-244348207868,1,3627643778108,5,2,1,3508030397348,-10139643818022,1,1,1299889238124,7,3,1,1694208508294] ++ ([0,2,5,5441465667162,3,-4698178150860,9,2,1,1941117439336,-10139643818022,1,1,1707148784,11,3,1,127295550282,0,2,9,5441465667162,3,2560723176,13,3,1,3507176822956,-10139643818022,2,9,-266170145496,5,2560723176,15,4,1,1747787134024,0,3,13,7037558755728,11,-6481966334968,7,-214314502920,21,3] ++ [1,3666471283515,-10139643818022,1,5,-475322658501,23,4,1,1852649394461,0,2,21,7255287556216,7,-633763544668,29,4,1,3665617709123,-10139643818022,2,21,3414297568,13,-633763544668,31,5,1,2011090280629,0,3,29,8272637142470,23,-792204430840,15,-1316515733025,47,5,1,944806302901,0,1,15,4014904155615,63,6])) ++ ([1,1208109449506,0,2,47,-1579818879630,31,4817884986738,85,4,1,2813602639823,-10139643818022,1,21,3411474574768,87,5,1,999780750769,0,2,85,9069109445270,23,4264343218460,93,5,1,2812749065431,-10139643818022,2,85,4267871960,29,4264343218460,95,6,1,1158221636937,0,3,93,9927164570964,87,-950645317008,31,5117211862152] ++ ([127,7,1,355240805814,0,2,95,5620865817861,63,5970080505844,159,6,1,1655849474815,0,1,31,2131444834884,191,7,1,852868643692,0,2,159,5620865817861,63,2486685640698,223,7,1,802980831123,0,2,159,5970080505844,95,2486685640698,255,8,1,0,0,3,223,6423846648984,191,6822949149536] ++ [127,2841926446512])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,47,63,85,87,93,95,127,159,191,223,255],25,255,-14693006724148,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1819796909794,-10139643818022,6337160297735,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,47,63,85,87,93,95,127,159,191,223,255]⟩] [⟨1,1941971013728,-10139643818022,8395330394657,[(0, -122174103934)],[1,3,5,7,9,11,13,15,21,23,29,31,47,63,85,87,93,95,127,159,191,223,255]⟩]) (HAppend.hAppend [⟨2,5975020740,0,4523338408681,[(0, 1813821889054)],[2,3,7,11,15,23,31,47,63,87,95,127,159,191,223,255]⟩] (HAppend.hAppend [⟨3,128149124674,0,4767686616549,[(2, -244348207868),(1, 3627643778108)],[3,7,11,15,23,31,47,63,87,95,127,159,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3508030397348,-10139643818022,16474243392583,[(1, 1299889238124)],[5,7,13,15,21,23,29,31,47,63,85,87,93,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,1694208508294,0,11032777725421,[(5, 5441465667162),(3, -4698178150860)],[7,15,23,31,47,63,87,95,127,159,191,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,1941117439336,-10139643818022,10206591560535,[(1, 1707148784)],[9,11,13,15,29,31,47,63,93,95,127,159,191,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,127295550282,0,4765125893373,[(9, 5441465667162),(3, 2560723176)],[11,15,31,47,63,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3507176822956,-10139643818022,18284650984069,[(9, -266170145496),(5, 2560723176)],[13,15,29,31,47,63,93,95,127,159,191,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,1747787134024,0,11247092228341,[(13, 7037558755728),(11, -6481966334968),(7, -214314502920)],[15,31,47,63,95,127,159,191,223,255]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,3666471283515,-10139643818022,19031777722041,[(5, -475322658501)],[21,23,29,31,63,85,87,93,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,1852649394461,0,11776490165825,[(21, 7255287556216),(7, -633763544668)],[23,31,63,87,95,127,159,191,223,255]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨12,3665617709123,-10139643818022,21852641268995,[(21, 3414297568),(13, -633763544668)],[29,31,63,93,95,127,159,191,223,255]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,2011090280629,0,13580004126525,[(29, 8272637142470),(23, -792204430840),(15, -1316515733025)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,944806302901,0,7232188072726,[(15, 4014904155615)],[47,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,1208109449506,0,8812006952356,[(47, -1579818879630),(31, 4817884986738)],[63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 21 (default : Site)) (HAppend.hAppend [⟨16,2813602639823,-10139643818022,16581256392635,[(21, 3411474574768)],[85,87,93,95,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨17,999780750769,0,7512146947365,[(85, 9069109445270),(23, 4264343218460)],[87,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨18,2812749065431,-10139643818022,18389956835337,[(85, 4267871960),(29, 4264343218460)],[93,95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨19,1158221636937,0,8462792264373,[(93, 9927164570964),(87, -950645317008),(31, 5117211862152)],[95,127,223,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨20,355240805814,0,2841926446512,[(95, 5620865817861),(63, 5970080505844)],[127,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,1655849474815,0,12393927154828,[(31, 2131444834884)],[159,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,852868643692,0,6822949149536,[(159, 5620865817861),(63, 2486685640698)],[191,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨23,802980831123,0,6423846648984,[(159, 5970080505844),(95, 2486685640698)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,0,0,0,[(223, 6423846648984),(191, 6822949149536),(127, 2841926446512)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,47,63,85,87,93,95,127,159,191,223]⟩
def initial : Sparse.Cells := [(24, 124, 144782727210449),(23, 39, -170009150168882),(22, 38, -231264546544993),(21, 15, -161241639682348),(20, 47, -97316206054484),(19, 24, -157999173450946),(18, 4, -82187519150242),(17, 5, -34870526998280),(16, 1, -20718783491713),(15, 23, -211529663866614),(14, 8, -77946075425036),(13, 15, -193213312205608),(12, 3, -74266033185869),(11, 4, -50417869643699),(10, 1, -24130258066481),(9, 8, -110065308669956),(8, 2, -48871662327620),(7, 3, -33677956658720),(6, 1, -24953117497320),(5, 3, -41781252317452),(4, 1, -23654935407980),(3, 2, -24311070092936),(2, 1, -12879184835094),(1, 1, -24954824646104),(0, 1, -24832650542170)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,66,[]⟩,⟨3,21,[]⟩]
def batchB002 : List Choice := [⟨5,9,[]⟩,⟨7,3,[]⟩,⟨9,21,[]⟩,⟨11,6,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨21,2,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨85,1,[]⟩,⟨87,0,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R03594

namespace NOTTKernel.R03594
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03594

namespace NOTTKernel.R03594
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03594

namespace NOTTKernel.R03594
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03594

namespace NOTTKernel.R03594
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03594

namespace NOTTKernel.R03594
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03594

namespace NOTTKernel.R03594
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R03594

namespace NOTTKernel.R03594
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,15,21,31],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03594
