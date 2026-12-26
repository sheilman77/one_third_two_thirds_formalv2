import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06784
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,3,5,27],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006751913925,[],[[825157510281400000,0,0,1],[4592778773600000,7,0,1],[6445735099130000,7,3,4],[185295632554000000000,5,4,6],[22963893868000000000,25,6,20,157],[9645591320000000,1,0],[9645591320000000,1,1],[9645591320000000,1,2],[9645591320000000,1,3],[9645591320000000,1,4],[9645591320000000,1,5],[9645591320000000,1,6]]⟩
def wire : List Int := (([7,1,-6027324128055,20,0,0,0,580183307700,0,0,1,1,1,5787354791,0,1,0,574395952909,2,1,1,1038496625928,0,1,0,7793261784586,3,2,1,809605051462,0,2,2,457783148932,1,-1607635393342,5,2,1,4822795659,0,1,1,1929118264,7,3,1,808640492330] ++ [0,2,5,-2411453090013,3,2893677396,11,3,1,3858236529,0,1,3,2417240444799,15,4,1,2893677397,0,2,11,3858236528,7,3222987259732,19,3,1,1082622737135,0,1,3,-819053057019,23,4,1,1081658178003,0,2,19,3858236528,7,-1092070742692,27,4,1,276875922202,0,2]) ++ ([19,3222987259732,11,-1092070742692,31,5,1,275911363070,0,3,27,4822795660,23,4028734074665,15,-1365088428365,37,3,1,3858236527,0,1,5,2893677396,39,4,1,807675933198,0,2,37,-3215270786684,7,3858236528,47,5,1,1929118265,0,2,39,4028734074665,15,4822795660,55,5,1,1080693618871] ++ [0,2,39,-1365088428365,23,4822795660,63,6,1,274946803938,0,3,55,4834480889598,47,-1638106114038,31,5787354792,91,5,1,1929118264,0,1,27,1374734019690,95,6,1,964559132,0,2,91,5787354792,31,1649680823628,127,7,1,0,0,2,95,6751913924,63,1924627627566]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,19,23,27,31,37,39,47,55,63,91,95,127],20,127,-6027324128055,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,580183307700,0,1679203550078,[],[0,1,2,3,5,7,11,15,19,23,27,31,37,39,47,55,63,91,95,127]⟩] [⟨1,5787354791,0,1104807597169,[(0, 574395952909)],[1,3,5,7,11,15,19,23,27,31,37,39,47,55,63,91,95,127]⟩]) (HAppend.hAppend [⟨2,1038496625928,0,3170226139445,[(0, 7793261784586)],[2,3,7,11,15,19,23,27,31,39,47,55,63,91,95,127]⟩] [⟨3,809605051462,0,2712442990513,[(2, 457783148932),(1, -1607635393342)],[3,7,11,15,19,23,27,31,39,47,55,63,91,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4822795659,0,1102878478905,[(1, 1929118264)],[5,7,15,23,31,37,39,47,55,63,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,808640492330,0,3514331568919,[(5, -2411453090013),(3, 2893677396)],[7,15,23,31,39,47,55,63,95,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,3858236529,0,295202545714,[(3, 2417240444799)],[11,15,27,31,47,63,91,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,2893677397,0,291344309187,[(11, 3858236528),(7, 3222987259732)],[15,31,47,63,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,1082622737135,0,4610260548138,[(3, -819053057019)],[19,23,27,31,55,63,91,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨9,1081658178003,0,5685166812217,[(19, 3858236528),(7, -1092070742692)],[23,31,55,63,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,276875922202,0,1387273288406,[(19, 3222987259732),(11, -1092070742692)],[27,31,63,91,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,275911363070,0,1656432737552,[(27, 4822795660),(23, 4028734074665),(15, -1365088428365)],[31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,3858236527,0,1099984801509,[(5, 2893677396)],[37,39,47,55,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,807675933198,0,4315255588193,[(37, -3215270786684),(7, 3858236528)],[39,47,55,63,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,1929118265,0,286521513528,[(39, 4028734074665),(15, 4822795660)],[47,63,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,1080693618871,0,6759108517164,[(39, -1365088428365),(23, 4822795660)],[55,63,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,274946803938,0,1924627627566,[(55, 4834480889598),(47, -1638106114038),(31, 5787354792)],[63,127]⟩] (List.replicate 27 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,1929118264,0,12539268716,[(27, 1374734019690)],[91,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨18,964559132,0,6751913924,[(91, 5787354792),(31, 1649680823628)],[95,127]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,0,0,0,[(95, 6751913924),(63, 1924627627566)],[127]⟩]))))))).toArray,[1,2,3,5,7,11,15,19,23,27,31,37,39,47,55,63,91,95]⟩
def initial : Sparse.Cells := [(19, 50, 30847999615472),(18, 18, 12068037646526),(17, 4, 3283458362350),(16, 32, -42929656563798),(15, 9, -49218500934085),(14, 9, -8225449911057),(13, 4, -21345309011714),(12, 1, -5448105379486),(11, 14, -14334101665784),(10, 4, -2215477716410),(9, 5, -22436952187211),(8, 2, -6474948877063),(7, 5, -3019191176303),(6, 2, -2361873427),(5, 3, -12693507555128),(4, 1, -5450999056882),(3, 2, -4836842763025),(2, 1, 1765937656531),(1, 1, -5452928175146),(0, 1, -6027324128055)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,134,[]⟩]
def batchB001 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,44,[]⟩,⟨7,6,[]⟩,⟨11,8,[]⟩,⟨15,4,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨37,8,[]⟩,⟨39,2,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R06784

namespace NOTTKernel.R06784
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06784

namespace NOTTKernel.R06784
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06784

namespace NOTTKernel.R06784
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06784

namespace NOTTKernel.R06784
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 18, 8083143776095157545766825259604304473750727783931796388696682930648919647642215841029660007234863173204333154532578438443429555189929759934173259176242338024522849367113946996120236604196338372540745408905428137316751390607318672728600424701790873732859995069579320053490807088819432725728383220295835796617529579488180511950183420811335046493433224031702989605102717028934255777020252335532639799450894031131803120709629196086531972529427135869043281318187848482676393051904671765824689238778580003427303519307634572378508494522327817435632022674053400999109317391461092719332936092262419)] 9 14551691705632587985786509313)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(2251799813685248, 10, 20949844193680003739238217043823899351031274575909013266753378795908411038374016133762301030292237813733842524232628017774665175236094982278117423384192835653175226387132121944578521874098711602084121998598968589445877959379767908403412941045446948994643627170042688833024665595027488545970725710021499602898079998253814179749393532477459)] 2 96295),(Sparse.frame 126 [(1125899906842624, 12, 1606250566643001819332884301372015497218174144729745602623592498794219370850574641639745653734190479461638753522530538681628189342697964247690870021256074816901029701504383812592744024036802590996737772379242312137632255037032408901215814773482417818275227065661125185726576713748877958870149328398363895294103673395639295402023879623648878489213362401437905040918378376692997172423607904501563411)] 4 403890579471),(Sparse.frame 127 [(562949953421312, 18, 8083143776095157545766825259604304473750727783931796388696682930648919647642215841029660007234863173204333154532578438443429555189929759934173259176242338024522849367113946996120236604196338372540745408905428137316751390607318672728600424701790873732859995069579320053490807088819432725728383220295835796617529579488180511950183420811335046493433224031702989605102717028934255777020252335532639799450894031131803120709629196086531972529427135869043281318187848482676393051904671765824689238778580003427303519307634572378508494522327817435632022674053400999109317391461092719332936092262419)] 6 1694039873037555719)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 134 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 38 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06784

namespace NOTTKernel.R06784
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R06784

namespace NOTTKernel.R06784
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06784

namespace NOTTKernel.R06784
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R06784

namespace NOTTKernel.R06784
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,3,5,27],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06784
