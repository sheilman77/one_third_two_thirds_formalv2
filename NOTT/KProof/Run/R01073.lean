import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01073
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,13,63],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003423071896,[],[[306846337239400000,0,1,2],[424043214016400000,0,4,5],[146754004303600000,0,6,7],[61178222220300000,4,1,2],[30589111110150000000,25,7,20,173],[4278839870000000,1,0],[4278839870000000,1,1],[4278839870000000,1,2],[4278839870000000,1,3],[4278839870000000,1,4],[4278839870000000,1,5],[4278839870000000,1,6],[4278839870000000,1,7]]⟩
def wire : List Int := (([8,4,-8002749872057,23,0,0,0,659743039874,0,0,1,1,1,703852901664,0,1,0,-44109861790,2,1,1,2995187908,0,1,0,656747851966,3,2,1,47105049698,0,2,2,-88219723580,1,1313495703932,5,2,1,1270669494104,0,1,1,1934830187514,7,3,1,613921642138] ++ [0,2,5,1970243555898,3,-1700449777320,9,2,1,703425017677,0,1,1,855767974,11,3,1,46677165711,0,2,9,1970243555898,3,1283651961,13,3,1,1270241610117,0,2,9,1368013595074,5,1283651961,15,4,1,613493758151,0,3,13,2626991407864,11,-2267266369760,7,1711535948,23,4]) ++ ([1,613493758151,0,1,7,1711535948,31,5,1,613065874164,0,2,23,2139419935,15,2139419935,39,4,1,613493758151,0,1,7,4242143676112,47,5,1,613065874164,0,2,39,2139419935,15,4242571560099,55,5,1,613065874164,0,2,39,2139419935,23,2139419935,63,6,1,612637990177] ++ ([0,3,55,2567303922,47,2567303922,31,2567303922,77,4,1,1269813726130,0,1,13,1711535948,79,5,1,613065874164,0,2,77,3283739259830,15,2139419935,95,6,1,612637990177,0,2,79,2567303922,31,2567303922,111,6,1,612637990177,0,2,79,4242999444086,47,2567303922,127,7] ++ [1,612210106190,0,3,111,2995187909,95,2995187909,63,2995187909,191,7,1,427883987,0,1,63,5753010786366,255,8,1,0,0,2,191,3423071896,127,4897680849520])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,191,255],23,255,-8002749872057,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,659743039874,0,3207928171873,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,191,255]⟩] [⟨1,703852901664,0,3952895747419,[(0, -44109861790)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,191,255]⟩]) (HAppend.hAppend [⟨2,2995187908,0,2551180319907,[(0, 656747851966)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,191,255]⟩] (HAppend.hAppend [⟨3,47105049698,0,2639400043487,[(2, -88219723580),(1, 1313495703932)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,1270669494104,0,6877337853132,[(1, 1934830187514)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,613921642138,0,4907094297234,[(5, 1970243555898),(3, -1700449777320)],[7,15,23,31,39,47,55,63,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,703425017677,0,4608359947424,[(1, 855767974)],[9,11,13,15,31,47,63,77,79,95,111,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,46677165711,0,2638116391526,[(9, 1970243555898),(3, 1283651961)],[11,15,31,47,63,79,95,111,127,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1270241610117,0,7532374169150,[(9, 1368013595074),(5, 1283651961)],[13,15,31,47,63,77,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,613493758151,0,4905382761286,[(13, 2626991407864),(11, -2267266369760),(7, 1711535948)],[15,31,47,63,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,613493758151,0,4905382761286,[(7, 1711535948)],[23,31,55,63,95,127,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,613065874164,0,4903243341351,[(23, 2139419935),(15, 2139419935)],[31,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,613493758151,0,4905382761286,[(7, 4242143676112)],[39,47,55,63,111,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,613065874164,0,4903243341351,[(39, 2139419935),(15, 4242571560099)],[47,63,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,613065874164,0,4903243341351,[(39, 2139419935),(23, 2139419935)],[55,63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,612637990177,0,4900676037429,[(55, 2567303922),(47, 2567303922),(31, 2567303922)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨16,1269813726130,0,8186982601181,[(13, 1711535948)],[77,79,95,111,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,613065874164,0,4903243341351,[(77, 3283739259830),(15, 2139419935)],[79,95,111,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,612637990177,0,4900676037429,[(79, 2567303922),(31, 2567303922)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,612637990177,0,4900676037429,[(79, 4242999444086),(47, 2567303922)],[111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,612210106190,0,4897680849520,[(111, 2995187909),(95, 2995187909),(63, 2995187909)],[127,255]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨21,427883987,0,3423071896,[(63, 5753010786366)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(191, 3423071896),(127, 4897680849520)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,191]⟩
def initial : Sparse.Cells := [(22, 98, 32714565128816),(21, 28, 21196657106914),(20, 70, -331415597457586),(19, 21, -51344270378219),(18, 21, -140393345321663),(17, 10, -62483187463314),(16, 2, -12785313193275),(15, 28, -139887644911334),(14, 6, -30676140481532),(13, 11, -31319317698907),(12, 3, -8983840290325),(11, 11, -77964071240711),(10, 3, -21705136710817),(9, 8, -56282468149179),(8, 2, -12788736265171),(7, 3, -20240778879639),(6, 1, -8046003965873),(5, 3, -21710271318661),(4, 1, -6112029546333),(3, 2, -14167585773586),(2, 1, -7346002020091),(1, 1, -8046859733847),(0, 1, -8002749872057)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,68,[]⟩]
def batchB001 : List Choice := [⟨2,177,[]⟩]
def batchB002 : List Choice := [⟨3,59,[]⟩,⟨5,9,[]⟩,⟨7,16,[]⟩]
def batchB005 : List Choice := [⟨9,15,[]⟩,⟨11,14,[]⟩,⟨13,6,[]⟩,⟨15,8,[]⟩,⟨23,6,[]⟩,⟨31,3,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨77,3,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB005))⟩
end NOTTKernel.R01073

namespace NOTTKernel.R01073
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01073

namespace NOTTKernel.R01073
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01073

namespace NOTTKernel.R01073
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01073

namespace NOTTKernel.R01073
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01073

namespace NOTTKernel.R01073
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(4503599627370496, 17, 10641079222453777686878560022225777151830961184725026354645683022938214214851547157507153953160810601694538359678219936672445835032892026285670896835905934002953935424419471215559087579220411043661066150872237451570434449059688931583087672554877087786279755842272636926086289314520971565896176638476751053670996243861851598866528697219238099106164690552470186105410463932937758709281581532808130135174600333459796291276396831034744609805066847065428311046723527753957920994906644854454579080329534863061477711366913908052670780934528386227834967102061784246529322024941642918307809468438)] 13 517439297556710946293322861739284520507394)]
theorem rootB001 : Sparse.beginGate view 2 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(9007199254740992, 8, 791272942668554086953560007179109194044260851549640960815672902971736981874059746438102345397788645429920699157327821721896443803630243213730175919078006952159197153684049576499523121027166745822081192864576806558474403487199310021301046951212562495555496804864862022765007306774)] 1 95),(Sparse.frame 126 [(9007199254740992, 17, 37284272623375104112769821678695273290337842838592761936326092943525477704872758811563605364493614922550105534392008667139416302743435404710934483360157075536074054697132854032321033724540799087031670979258396969098925792805790536472671128192094770641346953089274671548198473971054122939059808463934421356621234748293159258282207184413340056961278120707938785258577112660503324291305893851529543242984166506319858116139083231303553956708963557975763985897867512938614557127956929578329585675170098397644110225842864245261566094058354749565817365167990146874582681351547505511051362927012708374)] 3 398620703),(Sparse.frame 127 [(4503599627370496, 17, 10641079222453777686878560022225777151830961184725026354645683022938214214851547157507153953160810601694538359678219936672445835032892026285670896835905934002953935424419471215559087579220411043661066150872237451570434449059688931583087672554877087786279755842272636926086289314520971565896176638476751053670996243861851598866528697219238099106164690552470186105410463932937758709281581532808130135174600333459796291276396831034744609805066847065428311046723527753957920994906644854454579080329534863061477711366913908052670780934528386227834967102061784246529322024941642918307809468438)] 12 252655907010112766744786553583635019779)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 [] sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 [] sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 [] [] 177 :=
  FilterStep.segment view sB001P00000_1 96 [] [] 81 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R01073

namespace NOTTKernel.R01073
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R01073

namespace NOTTKernel.R01073
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01073

namespace NOTTKernel.R01073
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01073

namespace NOTTKernel.R01073
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB005))
end NOTTKernel.R01073

namespace NOTTKernel.R01073
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,13,63],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01073
