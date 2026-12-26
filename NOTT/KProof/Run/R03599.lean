import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03599
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,15,21,93],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10030635235129,[],[[325065384290900000,4,1,2],[337467307854600000,4,5,6],[124019235637000000000,5,4,6],[32544832473000000000,1,7],[38294043910000000,1,0],[38294043910000000,1,1],[38294043910000000,1,2],[38294043910000000,1,3],[38294043910000000,1,4],[38294043910000000,1,5],[38294043910000000,1,6]]⟩
def wire : List Int := (([8,6,-28029052817756,24,0,0,0,3517936677797,0,0,1,1,0,3750754873170,0,1,0,-232818195373,2,1,1,26805830734,0,1,0,3491130847063,3,2,1,259624026107,0,2,2,-465636390746,1,6982261694126,5,2,1,6884950947562,0,1,1,-6268392148784,7,3,1,3393820100499] ++ [0,2,5,10473392541189,3,-9402588223176,9,2,1,3746925468779,0,1,1,7658808782,11,3,1,255794621716,0,2,9,10473392541189,3,11488213173,13,3,1,6881121543171,0,2,9,-9402588223176,5,11488213173,15,4,1,3635666896227,0,3,13,12981818587776,11,-13519489098044,7,-967387182912,21,3]) ++ ([1,6878759272016,0,1,5,18575026638,23,4,1,3387628424953,0,2,21,13964523388252,7,24766702184,29,4,1,6874929867625,0,2,21,15317617564,13,24766702184,31,5,1,3629475220681,0,3,29,16227273234720,23,-1209233978640,15,30958377730,47,5,1,11488213172,0,1,15,18120893415275,63,6] ++ ([1,5296537626,0,2,47,37150053276,31,21745072098330,85,4,1,10127945981690,0,1,21,-12996746838696,87,5,1,6636815134627,0,2,85,17455654235315,23,-16245933548370,93,5,1,10124116577299,0,2,85,19147021955,29,-16245933548370,95,6,1,6878661930355,0,3,93,19472727881664,87,-1451080774368,31,-19495120258044] ++ [127,7,1,3254483247300,0,2,95,25369250781385,63,-22744306967718,221,6,1,6869633329999,0,1,93,19526899483800,223,7,1,3624178683055,0,2,221,22718182528608,95,22781382731100,255,8,1,0,0,2,223,28993429464440,127,26035865978400])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,47,63,85,87,93,95,127,221,223,255],24,255,-28029052817756,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3517936677797,0,10967096050679,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,47,63,85,87,93,95,127,221,223,255]⟩] [⟨1,3750754873170,0,14923863288488,[(0, -232818195373)],[1,3,5,7,9,11,13,15,21,23,29,31,47,63,85,87,93,95,127,221,223,255]⟩]) (HAppend.hAppend [⟨2,26805830734,0,7475965203616,[(0, 3491130847063)],[2,3,7,11,15,23,31,47,63,87,95,127,223,255]⟩] (HAppend.hAppend [⟨3,259624026107,0,7941601594362,[(2, -465636390746),(1, 6982261694126)],[3,7,11,15,23,31,47,63,87,95,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,6884950947562,0,30955607837510,[(1, -6268392148784)],[5,7,13,15,21,23,29,31,47,63,85,87,93,95,127,221,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3393820100499,0,20482215296321,[(5, 10473392541189),(3, -9402588223176)],[7,15,23,31,47,63,87,95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,3746925468779,0,18403505922378,[(1, 7658808782)],[9,11,13,15,29,31,47,63,93,95,127,221,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,255794621716,0,7930113381189,[(9, 10473392541189),(3, 11488213173)],[11,15,31,47,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,6881121543171,0,34431421067009,[(9, -9402588223176),(5, 11488213173)],[13,15,29,31,47,63,93,95,127,221,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3635666896227,0,21449602479233,[(13, 12981818587776),(11, -13519489098044),(7, -967387182912)],[15,31,47,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨10,6878759272016,0,37791920518624,[(5, 18575026638)],[21,23,29,31,63,85,87,93,95,127,221,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨11,3387628424953,0,23827397130372,[(21, 13964523388252),(7, 24766702184)],[23,31,63,87,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,6874929867625,0,41263904343732,[(21, 15317617564),(13, 24766702184)],[29,31,63,93,95,127,221,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,3629475220681,0,25036631109012,[(29, 16227273234720),(23, -1209233978640),(15, 30958377730)],[31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,11488213172,0,3328709063958,[(15, 18120893415275)],[47,63,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,5296537626,0,3291559010682,[(47, 37150053276),(31, 21745072098330)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 21 (default : Site)) [⟨16,10127945981690,0,67409690220732,[(21, -12996746838696)],[85,87,93,95,127,221,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,6636815134627,0,49954035985417,[(85, 17455654235315),(23, -16245933548370)],[87,95,127,223,255]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,10124116577299,0,70877844641449,[(85, 19147021955),(29, -16245933548370)],[93,95,127,221,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨19,6878661930355,0,51405116759785,[(93, 19472727881664),(87, -1451080774368),(31, -19495120258044)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,3254483247300,0,26035865978400,[(95, 25369250781385),(63, -22744306967718)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 93 (default : Site)) (HAppend.hAppend [⟨21,6869633329999,0,51711611993048,[(93, 19526899483800)],[221,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨22,3624178683055,0,28993429464440,[(221, 22718182528608),(95, 22781382731100)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,0,0,0,[(223, 28993429464440),(127, 26035865978400)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,47,63,85,87,93,95,127,221,223]⟩
def initial : Sparse.Cells := [(23, 75, 359099348940233),(22, 28, -531418112887907),(21, 4, -124741903151532),(20, 47, -1144984264160980),(19, 24, -1044302125397207),(18, 4, -202849501086732),(17, 5, -204654594320125),(16, 1, -47508434973971),(15, 23, -186425097259499),(14, 8, -97891645386151),(13, 15, -415006733774506),(12, 3, -106622412489606),(11, 4, -109618079387989),(10, 1, -34511688135275),(9, 8, -242858792708351),(8, 2, -72175575376263),(7, 3, -64041010917254),(6, 1, -28254212204347),(5, 3, -89145214747518),(4, 1, -34530263161913),(3, 2, -46283167680442),(2, 1, -24537921970693),(1, 1, -28261871013129),(0, 1, -28029052817756)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,159,[]⟩]
def batchB001 : List Choice := [⟨3,69,[]⟩,⟨5,12,[]⟩]
def batchB003 : List Choice := [⟨7,22,[]⟩,⟨9,28,[]⟩,⟨11,20,[]⟩,⟨13,8,[]⟩,⟨15,12,[]⟩]
def batchB008 : List Choice := [⟨21,5,[]⟩,⟨23,3,[]⟩,⟨29,3,[]⟩,⟨31,2,[]⟩,⟨47,4,[]⟩,⟨63,1,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨221,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB008))⟩
end NOTTKernel.R03599

namespace NOTTKernel.R03599
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03599

namespace NOTTKernel.R03599
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03599

namespace NOTTKernel.R03599
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03599

namespace NOTTKernel.R03599
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(18014398509481984, 14, 8927833736259637961521355943636339572424063540658342812270950163095639645706220431030129228611367586967236317813127049442927334423109542745287375581885889343815920657220085274032616036529832451072422449324794855529378623104265614018163313171788828662795796191504603701210862801169564274782669470730727809710372863732964616679645849821324569493196142678765498500017514184974086483609574395730625658170102366659104089887944567998984651940160213264322375738918937544811696491268986123044679692678979607)] 9 19504660346160166724792489986)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 124 [(18014398509481984, 4, 5972441344050741792971637786968655097049223970662524664481251149551094967617195911800027097767735310916725007974929411638139585813160108055)] 1 63),(Sparse.frame 125 [(36028797018963968, 13, 373906511017676288234182012019203221277631233474005795703934403491888200166611776972954661233176467673130748705235525930601023307459528218337155025596406043262545328260797066471939096809873674029895763733290177055782788041030885041731625498400727909546509045882229839471335819304300239153384357857122635213364342842495671559618755836878672399440396006238080057443159513929824408615895863601090347666638543830554620866790141388798075908119)] 1 63),(Sparse.frame 126 [(36028797018963968, 13, 14322853464957565942495467768507742613042176287010255216623240298714575250769962297329894728956252307606341376434681362037384849418870577944787564625736652634151702234335381063420230486540179245470002854542985422521057797764695701914003034240949485882794982672159294924942562259566523139968255373961320463111048356000061973511855742598058320226313337015633009195316712565931358610119159057645733005624344941748797419855066319154161201000117483915046941368237114081226775)] 7 4650273405590097123335),(Sparse.frame 127 [(18014398509481984, 14, 8927833736259637961521355943636339572424063540658342812270950163095639645706220431030129228611367586967236317813127049442927334423109542745287375581885889343815920657220085274032616036529832451072422449324794855529378623104265614018163313171788828662795796191504603701210862801169564274782669470730727809710372863732964616679645849821324569493196142678765498500017514184974086483609574395730625658170102366659104089887944567998984651940160213264322375738918937544811696491268986123044679692678979607)] 7 4650273405590097123335)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 159 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 63 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R03599

namespace NOTTKernel.R03599
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R03599

namespace NOTTKernel.R03599
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03599

namespace NOTTKernel.R03599
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03599

namespace NOTTKernel.R03599
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03599

namespace NOTTKernel.R03599
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB008))
end NOTTKernel.R03599

namespace NOTTKernel.R03599
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,15,21,93],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03599
