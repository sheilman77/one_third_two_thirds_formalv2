import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01802
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,39],5)
def packet : Insertion.Rows.Replay.Packet := ⟨94248000000000,943092189761325912,[1,1,1,2,1,3,1,3,2,8,3,11,3,11,6,28,3,14,9,51],[[21684762376840332000000,0,4,5],[2671586797731112800000,4,3,4],[490010844688873200000,7,4,5],[490885401490767360000000,1,6],[60091433931651091200000,23],[874556801894160000000,1,0],[874556801894160000000,1,1],[874556801894160000000,1,2],[874556801894160000000,1,3],[874556801894160000000,1,4],[874556801894160000000,1,5],[1,33,11,0,1802743017949532736000000000],[1,34,11,1,600914339316510912000000000],[1,33,13,1,2403657357266043648000000000],[1,34,13,0,1201828678633021824000000000],[1,33,15,1,600914339316510912000000000],[1,34,15,0,75114292414563864000000000],[1,33,31,1,600914339316510912000000000],[1,34,31,0,54628576301500992000000000],[1,33,47,1,600914339316510912000000000],[1,34,47,0,54628576301500992000000000],[1,33,63,1,1201828678633021824000000000],[1,34,63,0,42922452808322208000000000],[1,33,111,1,600914339316510912000000000],[1,34,111,0,42922452808322208000000000],[1,33,127,1,1802743017949532736000000000],[1,34,127,0,35347902312735936000000000]]⟩
def wire : List Int := (([7,5,-4872665199276,20,0,0,0,526411958131,0,0,1,1,0,546120169537,0,1,0,-19708211406,2,1,0,525484026714,0,1,0,927931417,3,2,0,545192238120,0,2,2,-39416422812,1,1855862834,5,2,1,545192238120,0,1,1,1855862834,7,3,1,694125680245] ++ [0,2,5,-446800326375,3,-446800326375,9,2,1,241092594987,0,1,1,610055149100,11,3,1,240164663570,-6375884255544,2,9,2783794251,3,915082723650,13,3,1,240164663570,12751768511088,2,9,2783794251,5,915082723650,15,4,1,389098105695,796985531943,3,13,-595733768500,11,-595733768500,7,1220110298200,23,4]) ++ ([1,306883437384,0,1,7,1548968971444,31,5,1,1855862834,579625841413,2,23,1525137872750,15,1936211214305,39,4,1,1213114187043,0,1,7,224865340523,47,5,1,908086612493,579625841413,2,39,1525137872750,15,-294123166275,55,5,1,825871944182,0,2,39,1936211214305,23,-2594942533990,63,6,1,520844369632] ++ [455420303967,3,55,1830165447300,47,2323453457166,31,-3113931040788,103,5,1,692269817411,0,1,39,2604221848160,111,6,1,387242242861,455420303967,2,103,1830165447300,47,3125066217792,119,6,1,305027574550,0,2,103,2323453457166,55,3125066217792,127,7,1,0,375052015032,3,119,2135193021850,111,2710695700027,63,3645910587424]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,103,111,119,127],20,127,-4872665199276,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,526411958131,0,2465587724386,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,103,111,119,127]⟩] [⟨1,546120169537,0,2485295935792,[(0, -19708211406)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,103,111,119,127]⟩]) (HAppend.hAppend [⟨2,525484026714,0,2748123293279,[(0, 927931417)],[2,3,7,11,15,23,31,39,47,55,63,103,111,119,127]⟩] [⟨3,545192238120,0,2787539716091,[(2, -39416422812),(1, 1855862834)],[3,7,11,15,23,31,39,47,55,63,103,111,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,545192238120,0,2787539716091,[(1, 1855862834)],[5,7,13,15,23,31,39,47,55,63,103,111,119,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,694125680245,0,3606086390830,[(5, -446800326375),(3, -446800326375)],[7,15,23,31,39,47,55,63,103,111,119,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,241092594987,0,1875240786692,[(1, 610055149100)],[9,11,13,15,31,47,63,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,240164663570,-6375884255544,1872456992441,[(9, 2783794251),(3, 915082723650)],[11,15,31,47,63,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,240164663570,12751768511088,1872456992441,[(9, 2783794251),(5, 915082723650)],[13,15,31,47,63,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,389098105695,796985531943,2468190760941,[(13, -595733768500),(11, -595733768500),(7, 1220110298200)],[15,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,306883437384,0,2057117419386,[(7, 1548968971444)],[23,31,55,63,119,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,1855862834,579625841413,531979546636,[(23, 1525137872750),(15, 1936211214305)],[31,63,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,1213114187043,0,7062868327176,[(7, 224865340523)],[39,47,55,63,103,111,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,908086612493,579625841413,5835761917819,[(39, 1525137872750),(15, -294123166275)],[47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,825871944182,0,5260259239642,[(39, 1936211214305),(23, -2594942533990)],[55,63,119,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,520844369632,455420303967,3645910587424,[(55, 1830165447300),(47, 2323453457166),(31, -3113931040788)],[63,127]⟩] (List.replicate 39 (default : Site))) (HAppend.hAppend [⟨16,692269817411,0,4458646479016,[(39, 2604221848160)],[103,111,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,387242242861,455420303967,2710695700027,[(103, 1830165447300),(47, 3125066217792)],[111,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,305027574550,0,2135193021850,[(103, 2323453457166),(55, 3125066217792)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,0,375052015032,0,[(119, 2135193021850),(111, 2710695700027),(63, 3645910587424)],[127]⟩]))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,103,111,119]⟩
def initial : Sparse.Cells := [(19, 51, 48559428163561),(18, 9, -10544441075331),(17, 14, -10295721925637),(16, 3, -7545328199443),(15, 28, -89852382280389),(14, 6, -28719870554138),(13, 11, -42616618463801),(12, 3, -15357993743923),(11, 11, -20801632526398),(10, 3, -11385682851160),(9, 8, -29481053007927),(8, 2, 17248567730647),(7, 3, -31378693025182),(6, 1, -4282318261582),(5, 3, -16032589765492),(4, 1, -4890517547848),(3, 2, -9801671238519),(2, 1, -4871737267859),(1, 1, -4892373410682),(0, 1, -4872665199276)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,12,[]⟩,⟨7,12,[]⟩,⟨9,33,[]⟩]
def batchB003 : List Choice := [⟨11,69,[1,2,3,4,17,18,19,29,30,31,32,43,44,45,46,57,58,59]⟩,⟨13,3,[]⟩,⟨15,4,[]⟩,⟨23,4,[]⟩,⟨31,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R01802

namespace NOTTKernel.R01802
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01802

namespace NOTTKernel.R01802
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01802

namespace NOTTKernel.R01802
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01802

namespace NOTTKernel.R01802
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01802

namespace NOTTKernel.R01802
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01802

namespace NOTTKernel.R01802
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R01802

namespace NOTTKernel.R01802
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,39],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01802
