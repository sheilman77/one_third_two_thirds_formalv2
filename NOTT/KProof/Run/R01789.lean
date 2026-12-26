import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01789
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,23,151],5)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10037516539528,[],[[37929326590800000,3,5,6,5],[48103533670460000,7,6,7],[34789632896250000000,1,8],[1335558581813000000000,5,7,8],[41685043920000000,1,0],[41685043920000000,1,1],[41685043920000000,1,2],[41685043920000000,1,3],[41685043920000000,1,4],[41685043920000000,1,5],[41685043920000000,1,6],[41685043920000000,1,7]]⟩
def wire : List Int := (([9,5,-34467414045994,30,0,0,0,3512311324759,0,0,1,1,0,3508142820367,0,1,0,4168504392,2,1,0,3508142820367,0,1,0,4168504392,3,2,0,3503974315975,0,2,2,8337008784,1,8337008784,5,2,1,3503974315975,0,1,1,8337008784,7,3,1,3535080085313] ++ ([0,2,5,-93317308014,3,-93317308014,9,2,1,3503974315975,0,1,1,8337008784,11,3,1,3499805811583,0,2,9,12505513176,3,12505513176,13,3,1,3499805811583,0,2,9,12505513176,5,12505513176,15,4,1,3530911580921,0,3,13,-124423077352,11,-124423077352,7,16674017568,23,4] ++ [1,6062083492114,0,1,7,-10108013627204,31,5,1,6057914987722,0,2,23,20842521960,15,-12635017034005,39,4,1,3116344041284,0,1,7,1674944176116,47,5,1,3112175536892,0,2,39,20842521960,15,2093680220145,55,5,1,5643347448085,0,2,39,-12635017034005,23,2093680220145,63,6,1,5639178943693])) ++ (([0,3,55,25011026352,47,-15162020440806,31,2512416264174,95,6,1,427073052813,0,1,31,33785051609454,127,7,1,8337008784,0,2,95,2931152308203,63,39415893544363,151,5,1,8197151191142,0,1,23,-10675338495140,159,6,1,8192982686750,0,2,151,25011026352,31,-12810406194168,183,6,1,7778415147113] ++ [0,2,151,2512416264174,55,-12810406194168,191,7,1,7774246642721,0,3,183,29179530744,159,2931152308203,63,-14945473893196,223,7,1,2562140751841,0,2,159,39415893544363,95,-14945473893196,255,8,1,2143404707812,0,3,223,3349888352232,191,45046735479272,127,-17080541592224,407,6,1,6053746483330,0,1,151,12860428246872]) ++ ([415,7,1,6049577978938,0,2,407,29179530744,159,15003832954684,439,7,1,5635010439301,0,2,407,2931152308203,183,15003832954684,447,8,1,5630841934909,0,3,439,33348035136,415,3349888352232,191,17147237662496,479,8,1,418736044029,0,2,415,45046735479272,223,17147237662496,511,9,1,0,0,3] ++ [479,3768624396261,447,50677577414181,255,19290642370308])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,407,415,439,447,479,511],30,511,-34467414045994,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3512311324759,0,26191875610736,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,407,415,439,447,479,511]⟩] (HAppend.hAppend [⟨1,3508142820367,0,26187707106344,[(0, 4168504392)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,407,415,439,447,479,511]⟩] [⟨2,3508142820367,0,26187707106344,[(0, 4168504392)],[2,3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,407,415,439,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3503974315975,0,26179370097560,[(2, 8337008784),(1, 8337008784)],[3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,407,415,439,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3503974315975,0,26179370097560,[(1, 8337008784)],[5,7,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,407,415,439,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,3535080085313,0,26307961679304,[(5, -93317308014),(3, -93317308014)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,407,415,439,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3503974315975,0,26179370097560,[(1, 8337008784)],[9,11,13,15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3499805811583,0,26166864584384,[(9, 12505513176),(3, 12505513176)],[11,15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3499805811583,0,26166864584384,[(9, 12505513176),(5, 12505513176)],[13,15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3530911580921,0,26291287661736,[(13, -124423077352),(11, -124423077352),(7, 16674017568)],[15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,6062083492114,0,38947147217701,[(7, -10108013627204)],[23,31,55,63,95,127,151,159,183,191,223,255,407,415,439,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,6057914987722,0,38926304695741,[(23, 20842521960),(15, -12635017034005)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,3116344041284,0,26484816403601,[(7, 1674944176116)],[39,47,55,63,127,183,191,255,439,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,3112175536892,0,26463973881641,[(39, 20842521960),(15, 2093680220145)],[47,63,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,5643347448085,0,41651005348799,[(39, -12635017034005),(23, 2093680220145)],[55,63,127,183,191,255,439,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,5639178943693,0,41625994322447,[(55, 25011026352),(47, -15162020440806),(31, 2512416264174)],[63,127,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨16,427073052813,0,5141253086287,[(31, 33785051609454)],[95,127,223,255,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,8337008784,0,2210100778084,[(95, 2931152308203),(63, 39415893544363)],[127,255,511]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨18,8197151191142,0,60356766629472,[(23, -10675338495140)],[151,159,183,191,223,255,407,415,439,447,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,8192982686750,0,60331755603120,[(151, 25011026352),(31, -12810406194168)],[159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨20,7778415147113,0,64366557380324,[(151, 2512416264174),(55, -12810406194168)],[183,191,255,439,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,7774246642721,0,64337377849580,[(183, 29179530744),(159, 2931152308203),(63, -14945473893196)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,2562140751841,0,20915862058757,[(159, 39415893544363),(95, -14945473893196)],[223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,2143404707812,0,19290642370308,[(223, 3349888352232),(191, 45046735479272),(127, -17080541592224)],[255,511]⟩] (List.replicate 151 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,6053746483330,0,48844539406277,[(151, 12860428246872)],[407,415,439,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,6049577978938,0,48815359875533,[(407, 29179530744),(159, 15003832954684)],[415,447,479,511]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,5635010439301,0,50710925449317,[(407, 2931152308203),(183, 15003832954684)],[439,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,5630841934909,0,50677577414181,[(439, 33348035136),(415, 3349888352232),(191, 17147237662496)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,418736044029,0,3768624396261,[(415, 45046735479272),(223, 17147237662496)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,0,0,0,[(479, 3768624396261),(447, 50677577414181),(255, 19290642370308)],[511]⟩]))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,407,415,439,447,479]⟩
def initial : Sparse.Cells := [(29, 237, 964476381404202),(28, 42, -111652617068890),(27, 80, -3254598351082305),(26, 12, -483117991733997),(25, 17, -735521531202454),(24, 3, -127413449148912),(23, 115, -2100184940807465),(22, 25, -570606530576460),(21, 51, -2967816227342726),(20, 9, -499532496101850),(19, 14, -818249282011350),(18, 3, -165994733889528),(17, 39, -276751779040215),(16, 11, -139779545361036),(15, 28, -1272859928311576),(14, 6, -264212573839836),(13, 11, -358236661621870),(12, 3, -98619844994148),(11, 11, -511415113065030),(10, 3, -133968718404108),(9, 8, -276428785954762),(8, 2, -68884806039284),(7, 3, -103327209058926),(6, 1, -34454908532818),(5, 3, -103644677522496),(4, 1, -34454908532818),(3, 2, -68909817065636),(2, 1, -34463245541602),(1, 1, -34463245541602),(0, 1, -34467414045994)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,14,[]⟩,⟨7,12,[]⟩,⟨9,11,[]⟩,⟨11,9,[]⟩,⟨13,9,[]⟩,⟨15,8,[]⟩,⟨23,8,[]⟩,⟨31,6,[]⟩,⟨39,5,[]⟩,⟨47,3,[]⟩]
def batchB010 : List Choice := [⟨55,3,[]⟩,⟨63,2,[]⟩,⟨95,5,[]⟩,⟨127,1,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨407,0,[]⟩,⟨415,0,[]⟩,⟨439,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB010)⟩
end NOTTKernel.R01789

namespace NOTTKernel.R01789
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01789

namespace NOTTKernel.R01789
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01789

namespace NOTTKernel.R01789
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01789

namespace NOTTKernel.R01789
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01789

namespace NOTTKernel.R01789
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01789

namespace NOTTKernel.R01789
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB010)
end NOTTKernel.R01789

namespace NOTTKernel.R01789
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,23,151],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01789
