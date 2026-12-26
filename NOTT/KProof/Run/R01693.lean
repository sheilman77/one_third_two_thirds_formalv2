import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01693
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,11,255],5)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007925133223,[],[[854133376354300000,0,6,7],[53869127730800000,4,5,6],[9208555295080000000,1,8],[8805703580000000,1,0],[8805703580000000,1,1],[8805703580000000,1,2],[8805703580000000,1,3],[8805703580000000,1,4],[8805703580000000,1,5],[8805703580000000,1,6],[8805703580000000,1,7]]⟩
def wire : List Int := (([9,5,-12222090473244,28,0,0,0,927900092370,0,0,1,1,0,927019522012,0,1,0,880570358,2,1,0,927019522012,0,1,0,880570358,3,2,0,926138951654,0,2,2,1761140716,1,1761140716,5,2,1,926138951654,0,1,1,1761140716,7,3,1,964475106285] ++ ([0,2,5,-115008463893,3,-115008463893,9,2,1,926138951654,0,1,1,1761140716,11,3,1,925258381296,0,2,9,2641711074,3,2641711074,13,3,1,925258381296,0,2,9,2641711074,5,2641711074,15,4,1,963594535927,0,3,13,-153344618524,11,-153344618524,7,3522281432,23,4] ++ [1,1002811260916,0,1,7,-153344618524,31,5,1,1001930690558,0,2,23,4402851790,15,-191680773155,39,4,1,385686533631,0,1,7,2315154290616,47,5,1,384805963273,0,2,39,4402851790,15,2893942863270,55,5,1,424022688262,0,2,39,-191680773155,23,2893942863270,63,6,1,423142117904])) ++ ([0,3,55,5283422148,47,-230016927786,31,3472731435924,87,5,1,1501405242878,0,1,23,-2492969909810,95,6,1,1500524672520,0,2,87,5283422148,31,-2991563891772,119,6,1,922616670224,0,2,87,3472731435924,55,-2991563891772,127,7,1,921736099866,0,3,119,6163992506,95,4051520008578,63,-3490157873734] ++ ([139,4,1,924377810938,0,1,11,8544856044975,143,5,1,962713965569,0,2,139,-191680773155,15,8545736615333,159,6,1,1001050120200,0,2,143,-230016927786,31,8546617185691,175,6,1,383925392915,0,2,143,3472731435924,47,8546617185691,191,7,1,422261547546,0,3,175,-268353082417,159,4051520008578] ++ [63,8547497756049,223,7,1,1499644102162,0,2,159,-3490157873734,95,6163992506,255,8,1,920855529508,0,3,223,4630308581232,191,-3988751855696,127,7044562864,511,9,1,0,0,1,255,8287699765572])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,511],28,511,-12222090473244,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,927900092370,0,6781759916503,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,511]⟩] (HAppend.hAppend [⟨1,927019522012,0,6780879346145,[(0, 880570358)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,511]⟩] [⟨2,927019522012,0,6780879346145,[(0, 880570358)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,511]⟩])) (HAppend.hAppend [⟨3,926138951654,0,6779118205429,[(2, 1761140716),(1, 1761140716)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,926138951654,0,6779118205429,[(1, 1761140716)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,964475106285,0,6894126669322,[(5, -115008463893),(3, -115008463893)],[7,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,926138951654,0,7317809482736,[(1, 1761140716)],[9,11,13,15,31,47,63,95,127,139,143,159,175,191,223,255,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,925258381296,0,7315167771662,[(9, 2641711074),(3, 2641711074)],[11,15,31,47,63,95,127,139,143,159,175,191,223,255,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,925258381296,0,7315167771662,[(9, 2641711074),(5, 2641711074)],[13,15,31,47,63,95,127,143,159,175,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,963594535927,0,7468512390186,[(13, -153344618524),(11, -153344618524),(7, 3522281432)],[15,31,47,63,95,127,143,159,175,191,223,255,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,1002811260916,0,7703812740120,[(7, -153344618524)],[23,31,55,63,87,95,119,127,159,191,223,255,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,1001930690558,0,8277317890626,[(23, 4402851790),(15, -191680773155)],[31,63,95,127,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,385686533631,0,4578972378706,[(7, 2315154290616)],[39,47,55,63,119,127,175,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,384805963273,0,4574569526916,[(39, 4402851790),(15, 2893942863270)],[47,63,127,175,191,255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,424022688262,0,4809869876850,[(39, -191680773155),(23, 2893942863270)],[55,63,119,127,191,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,423142117904,0,4804586454702,[(55, 5283422148),(47, -230016927786),(31, 3472731435924)],[63,127,191,255,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨16,1501405242878,0,11773639756866,[(23, -2492969909810)],[87,95,119,127,223,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,1500524672520,0,12346264337014,[(87, 5283422148),(31, -2991563891772)],[95,127,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨18,922616670224,0,8300908320942,[(87, 3472731435924),(55, -2991563891772)],[119,127,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,921736099866,0,8294744328436,[(119, 6163992506),(95, 4051520008578),(63, -3490157873734)],[127,255,511]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨20,924377810938,0,7311645490228,[(11, 8544856044975)],[139,143,159,175,191,223,255,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,962713965569,0,7503326263383,[(139, -191680773155),(15, 8545736615333)],[143,159,175,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,1001050120200,0,8350467918454,[(143, -230016927786),(31, 8546617185691)],[159,191,223,255,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,383925392915,0,4030594827459,[(143, 3472731435924),(47, 8546617185691)],[175,191,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,422261547546,0,4298947909876,[(175, -268353082417),(159, 4051520008578),(63, 8547497756049)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,1499644102162,0,12918008346804,[(159, -3490157873734),(95, 6163992506)],[223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,920855529508,0,8287699765572,[(223, 4630308581232),(191, -3988751855696),(127, 7044562864)],[255,511]⟩]) (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨27,0,0,0,[(255, 8287699765572)],[511]⟩]))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255]⟩
def initial : Sparse.Cells := [(27, 159, 132336918735256),(26, 159, -1185407343990692),(25, 36, -380771220584753),(24, 72, -48722905666887),(23, 22, -15592451286196),(22, 22, -88413169105826),(21, 11, -42068565597157),(20, 3, -11015853018363),(19, 51, -635773465759356),(18, 9, -111888032375808),(17, 14, -215660874151863),(16, 3, -44942315263191),(15, 28, -267276894819779),(14, 6, -59414528069757),(13, 11, -105736720526804),(12, 3, -30057908806341),(11, 11, -137827206345624),(10, 3, -37463405533761),(9, 8, -98843563181993),(8, 2, -24433614102192),(7, 3, -36650421153288),(6, 1, -12219448762170),(5, 3, -37003371678189),(4, 1, -12219448762170),(3, 2, -24438897524340),(2, 1, -12221209902886),(1, 1, -12221209902886),(0, 1, -12222090473244)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,159,[]⟩]
def batchB001 : List Choice := [⟨7,87,[]⟩]
def batchB002 : List Choice := [⟨9,73,[]⟩]
def batchB003 : List Choice := [⟨11,29,[]⟩,⟨13,29,[]⟩,⟨15,21,[]⟩]
def batchB006 : List Choice := [⟨23,26,[]⟩,⟨31,10,[]⟩,⟨39,37,[]⟩,⟨47,8,[]⟩,⟨55,10,[]⟩]
def batchB011 : List Choice := [⟨63,4,[]⟩,⟨87,4,[]⟩,⟨95,2,[]⟩,⟨119,2,[]⟩,⟨127,1,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB006 batchB011)))⟩
end NOTTKernel.R01693

namespace NOTTKernel.R01693
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01693

namespace NOTTKernel.R01693
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01693

namespace NOTTKernel.R01693
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01693

namespace NOTTKernel.R01693
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(18014398509481984, 21, 235608327533929122268756271046155015679269773883314229589236716857219350374686591822480872209038598463587541409025222554482176411295537299231061214440264100766294241283074254589709172037819893038805434667381815471662836442350700648258683453604065589231475615502311613082605603383363703274199814886071547262266617242594017029607669028216852241514437926003140706344238834206181062638767605756170150206785099048064083369895160718435985134359631016360471289574660587493476569439330028627738776252659477463632914892894434857033180613518574525342722551778539498819779366585366746690897396769165256137101503565086919717279832958292040309214693929827981577290426759456721386033279498790166507346804096673527539880788555115798764953266255164455689536397430811)] 14 1416745470399603640151788775609335618606217221)]
theorem rootB000 : Sparse.beginGate view 5 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(36028797018963968, 19, 25043284062250833180523549032050070683861313600975774176711975927143207622600282750920985771051031329946018755420574621532243544689940960251914128465530942361167939753485618776076806753890756579319689800936990568495811462374918651520365322880375306795519872138570428098736477983204879389537316713311982690556946094077114007405793341021341603942152602930299304288347081175898924124763056289370867088488670288873772944456730023202133948874946947621623035439258023289099383251545846224579991091774890229354857728785137331298893849911104373361139603321429557149360016605403924527574204209396811237673583865407889157784074080446902274700442210474469664811362029135427675381991981688092564815899)] 1 127),(Sparse.frame 127 [(18014398509481984, 21, 235608327533929122268756271046155015679269773883314229589236716857219350374686591822480872209038598463587541409025222554482176411295537299231061214440264100766294241283074254589709172037819893038805434667381815471662836442350700648258683453604065589231475615502311613082605603383363703274199814886071547262266617242594017029607669028216852241514437926003140706344238834206181062638767605756170150206785099048064083369895160718435985134359631016360471289574660587493476569439330028627738776252659477463632914892894434857033180613518574525342722551778539498819779366585366746690897396769165256137101503565086919717279832958292040309214693929827981577290426759456721386033279498790166507346804096673527539880788555115798764953266255164455689536397430811)] 12 337778442001248273885676568891843704845)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 159 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 63 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R01693

namespace NOTTKernel.R01693
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R01693

namespace NOTTKernel.R01693
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01693

namespace NOTTKernel.R01693
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01693

namespace NOTTKernel.R01693
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01693

namespace NOTTKernel.R01693
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01693

namespace NOTTKernel.R01693
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01693

namespace NOTTKernel.R01693
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB006 passB011)))
end NOTTKernel.R01693

namespace NOTTKernel.R01693
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,11,255],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01693
