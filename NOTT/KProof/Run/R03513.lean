import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03513
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,7,21,119],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10019024774687,[],[[328183891548000000,0,1,2],[222489722709700000,4,1,2],[59142045208600000,4,3,4],[427890505894000000000,5,2,4],[124905567234500000,4,5,6],[2224897227097000000,27,8688],[23780968360000000,1,0],[23780968360000000,1,1],[23780968360000000,1,2],[23780968360000000,1,3],[23780968360000000,1,4],[23780968360000000,1,5],[23780968360000000,1,6],[23780968360000000,1,7]]⟩
def wire : List Int := (([8,6,-18955518248396,26,0,0,0,2405894519912,-13349383362582,0,1,1,0,3036434856015,-13349383362582,1,0,-630540336103,2,1,1,16646677847,0,1,0,2389247842065,3,2,1,647187013950,0,2,2,-1261080672206,1,4778495684130,5,2,1,4284255865268,-13349383362582,1,1,786196896974,7,3,1,1985939276150] ++ ([0,2,5,6894949767354,3,-4016256786600,9,2,1,2399580898182,-13349383362582,1,1,1273707915666,11,3,1,10333056117,0,2,9,7167743526195,3,1910561873499,13,3,1,3647401907435,-13349383362582,2,9,-461624112279,5,1910561873499,15,4,1,1349085318317,0,3,13,9193266356472,11,-5355009048800,7,2547415831332,21,3] ++ [1,5349064570448,-13349383362582,1,5,-3194426115540,23,4,1,3050747981330,0,2,21,9193266356472,7,-4259234820720,29,4,1,4712210612615,-13349383362582,2,21,2547415831332,13,-4259234820720,31,5,1,2413894023497,0,3,29,11491582945590,23,3184269789165,15,-5324043525900,39,4,1,643574254023,0,1,7,5369460088508,47,5])) ++ ([1,6720296190,0,2,39,3184269789165,15,6711825110635,55,5,1,1708382959203,0,2,39,-5324043525900,23,6711825110635,63,6,1,1071529001370,0,3,55,3821123746998,47,-6388852231080,31,8054190132762,85,4,1,6504810893011,-13349383362582,1,21,-4622985290252,87,5,1,4206494303893,0,2,85,11491582945590,23,-5778731612815] ++ ([93,5,1,5867956935178,-13349383362582,2,85,3184269789165,29,-5778731612815,95,6,1,3569640346060,0,3,93,13789899534708,87,3821123746998,31,-6934477935378,119,6,1,2864129281766,0,2,87,8054190132762,55,-6934477935378,127,7,1,2227275323933,0,3,119,4457977704831,95,9396555154889,63,-8090224257941,247,7,1,636853957833] ++ [0,1,119,15590927267531,255,8,1,0,0,2,247,5094831662664,127,17818202591464])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,85,87,93,95,119,127,247,255],26,255,-18955518248396,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2405894519912,-13349383362582,7734671207636,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,85,87,93,95,119,127,247,255]⟩] (HAppend.hAppend [⟨1,3036434856015,-13349383362582,11384999721907,[(0, -630540336103)],[1,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,85,87,93,95,119,127,247,255]⟩] [⟨2,16646677847,0,5345423365571,[(0, 2389247842065)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,247,255]⟩])) (HAppend.hAppend [⟨3,647187013950,0,6606504037777,[(2, -1261080672206),(1, 4778495684130)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4284255865268,-13349383362582,18787805747470,[(1, 786196896974)],[5,7,13,15,21,23,29,31,39,47,55,63,85,87,93,95,119,127,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1985939276150,0,11892855980116,[(5, 6894949767354),(3, -4016256786600)],[7,15,23,31,39,47,55,63,87,95,119,127,247,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,2399580898182,-13349383362582,11863685690473,[(1, 1273707915666)],[9,11,13,15,29,31,47,63,93,95,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,10333056117,0,4695942164278,[(9, 7167743526195),(3, 1910561873499)],[11,15,31,47,63,95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,3647401907435,-13349383362582,19244217569550,[(9, -461624112279),(5, 1910561873499)],[13,15,29,31,47,63,93,95,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,1349085318317,0,10050951213078,[(13, 9193266356472),(11, -5355009048800),(7, 2547415831332)],[15,31,47,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,5349064570448,-13349383362582,29454193547628,[(5, -3194426115540)],[21,23,29,31,55,63,85,87,93,95,119,127,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,3050747981330,0,20260927191156,[(21, 9193266356472),(7, -4259234820720)],[23,31,55,63,87,95,119,127,247,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨12,4712210612615,-13349383362582,29273751411875,[(21, 2547415831332),(13, -4259234820720)],[29,31,63,93,95,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,2413894023497,0,17782168466285,[(29, 11491582945590),(23, 3184269789165),(15, -5324043525900)],[31,63,95,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,643574254023,0,6523395891608,[(7, 5369460088508)],[39,47,55,63,119,127,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,6720296190,0,3339126102443,[(39, 3184269789165),(15, 6711825110635)],[47,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,1708382959203,0,13549102080521,[(39, -5324043525900),(23, 6711825110635)],[55,63,119,127,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,1071529001370,0,9727978333523,[(55, 3821123746998),(47, -6388852231080),(31, 8054190132762)],[63,127,255]⟩] (List.replicate 21 (default : Site)))) (HAppend.hAppend [⟨18,6504810893011,-13349383362582,40231532008547,[(21, -4622985290252)],[85,87,93,95,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,4206494303893,0,28739949062957,[(85, 11491582945590),(23, -5778731612815)],[87,95,119,127,247,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨20,5867956935178,-13349383362582,41004657281061,[(85, 3184269789165),(29, -5778731612815)],[93,95,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨21,3569640346060,0,27214757746353,[(93, 13789899534708),(87, 3821123746998),(31, -6934477935378)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨22,2864129281766,0,20685758930195,[(87, 8054190132762),(55, -6934477935378)],[119,127,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,2227275323933,0,17818202591464,[(119, 4457977704831),(95, 9396555154889),(63, -8090224257941)],[127,255]⟩] (List.replicate 119 (default : Site)))) (HAppend.hAppend [⟨24,636853957833,0,5094831662664,[(119, 15590927267531)],[247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,0,0,0,[(247, 5094831662664),(127, 17818202591464)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,85,87,93,95,119,127,247]⟩
def initial : Sparse.Cells := [(25, 81, 153691191226176),(24, 12, -41310804376424),(23, 69, -1095591963160384),(22, 12, -228401931586796),(21, 24, -505931908672305),(20, 4, -157795347801236),(19, 5, -116391681980017),(18, 1, -39966656455899),(17, 33, -373293778564538),(16, 7, -103739854722943),(15, 11, -91446807335599),(14, 3, -36463959206753),(13, 15, -255390460184532),(12, 3, -103676766296057),(11, 4, -78151065381030),(10, 1, -35343671165647),(9, 8, -118230258381421),(8, 2, -62362041320302),(7, 3, -39958397374546),(6, 1, -31661734031415),(5, 3, -52572339472277),(4, 1, -32149245050107),(3, 2, -32634913978906),(2, 1, -16566270406331),(1, 1, -32935441947081),(0, 1, -32304901610978)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,173,[]⟩]
def batchB001 : List Choice := [⟨3,67,[]⟩]
def batchB002 : List Choice := [⟨5,37,[]⟩,⟨7,16,[]⟩]
def batchB004 : List Choice := [⟨9,64,[]⟩,⟨11,19,[]⟩]
def batchB006 : List Choice := [⟨13,13,[]⟩,⟨15,8,[]⟩,⟨21,1,[]⟩,⟨23,0,[]⟩,⟨29,1,[]⟩,⟨31,0,[]⟩,⟨39,10,[]⟩,⟨47,4,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB006)))⟩
end NOTTKernel.R03513

namespace NOTTKernel.R03513
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03513

namespace NOTTKernel.R03513
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03513

namespace NOTTKernel.R03513
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03513

namespace NOTTKernel.R03513
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(18014398509481984, 17, 1769618224158050616543753948566196804986918488116744882728920692139691517504435961763191064586236460363156854224698112045708797689188462919380099609808739830535130644411735915083208043222296868671923572628251289309041369708682117762075138374236967380811084761622178273928597487493339190474596576598820472288107488592721756579338225305908047928004215276453258519019784337338851903373077640996254786588976373495125270552268983513622377957419774451891570961004627956689114476740727342292054603181989074683353157549704424768249722902544199181844343963430934415798657020751502904287449676152006552583964368764953)] 11 81813550465121074656927472544651266)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(18014398509481984, 4, 8588722916485828691646030539288679265708149212721312008442642437499811161232620485646645426501507220112272605743079324387911938968102756377)] 2 129071),(Sparse.frame 126 [(36028797018963968, 17, 15290049448386112302388983296084943930414769665963839813764907886298752565051220270903467096553111537401990417625519831144064115752372242873423286950396293591808945169946864544637215580750971721598496074431848052776914373234932056302600569177681537947800321563097289067039679979358206600183179522962188888753275195255340365857202575144239533554589125924782385504988532381386941346585909073529238992131087814058918705839797965600152260097801469484804824710633465855076704698764319069379177939160929915994208687949415249854202306625372875677090273877857918116275340736185582172219061595770737212238708116596532240409)] 2 129079),(Sparse.frame 127 [(18014398509481984, 17, 1769618224158050616543753948566196804986918488116744882728920692139691517504435961763191064586236460363156854224698112045708797689188462919380099609808739830535130644411735915083208043222296868671923572628251289309041369708682117762075138374236967380811084761622178273928597487493339190474596576598820472288107488592721756579338225305908047928004215276453258519019784337338851903373077640996254786588976373495125270552268983513622377957419774451891570961004627956689114476740727342292054603181989074683353157549704424768249722902544199181844343963430934415798657020751502904287449676152006552583964368764953)] 10 39948022688047399734827867453443)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 173 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 77 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R03513

namespace NOTTKernel.R03513
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R03513

namespace NOTTKernel.R03513
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03513

namespace NOTTKernel.R03513
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03513

namespace NOTTKernel.R03513
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03513

namespace NOTTKernel.R03513
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03513

namespace NOTTKernel.R03513
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB006)))
end NOTTKernel.R03513

namespace NOTTKernel.R03513
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,7,21,119],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03513
