import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08568
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,5,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10038633885775,[],[[234811866307400000,4,4,5],[397190829843000000,4,5,6],[18810795550660000000,1,7],[1803722719151000000000,5,6,7],[48292357220000000,1,0],[48292357220000000,1,1],[48292357220000000,1,2],[48292357220000000,1,3],[48292357220000000,1,4],[48292357220000000,1,5],[48292357220000000,1,6]]⟩
def wire : List Int := (([8,7,-15330239084417,24,0,0,0,1914884205117,0,0,1,1,0,1910054969395,0,1,0,4829235722,2,1,0,1910054969395,0,1,0,4829235722,3,2,1,1905225733673,0,2,2,9658471444,1,9658471444,5,2,1,4169046415622,0,1,1,-4517982892454,7,3,1,4164217179900] ++ [0,2,5,14487707166,3,-6776974338681,11,3,1,2360494460749,0,1,3,-1365806181228,15,4,1,4619485906976,0,2,11,-9035965784908,7,-1821074908304,21,3,1,1645155478155,0,1,5,7571672812401,23,4,1,1640326242433,0,2,21,19316942888,7,10095563749868,31,5,1,2095594969509,0,2]) ++ ([23,-2276343635380,15,12619454687335,43,4,1,271777626874,0,1,11,8354867335500,47,5,1,2530769073101,0,2,43,-11294957231135,15,10443584169375,63,6,1,6878135634,0,2,47,15143345624802,31,12532301003250,69,3,1,4239525115903,0,1,5,-211436100843,71,4,1,4234695880181,0,2,69,19316942888] ++ ([7,-281914801124,79,5,1,4689964607257,0,2,71,-2276343635380,15,-352393501405,85,4,1,1715634178436,0,2,69,10095563749868,21,-281914801124,87,5,1,1710804942714,0,3,85,24146178610,71,12619454687335,23,-352393501405,95,6,1,2166073669790,0,3,87,-2731612362456,79,15143345624802,31,-422872201686,111,6] ++ [1,2601247773382,0,2,79,12532301003250,47,-422872201686,127,7,1,77356835915,0,3,111,17667236562269,95,14621017837125,63,-493350901967,223,7,1,2088716833875,0,1,95,541497851405,255,8,1,0,0,2,223,16709734671000,127,618854687320])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,223,255],24,255,-15330239084417,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1914884205117,0,10977441040458,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,223,255]⟩] [⟨1,1910054969395,0,10972611804736,[(0, 4829235722)],[1,3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,223,255]⟩]) (HAppend.hAppend [⟨2,1910054969395,0,10972611804736,[(0, 4829235722)],[2,3,7,11,15,23,31,43,47,63,71,79,87,95,111,127,223,255]⟩] (HAppend.hAppend [⟨3,1905225733673,0,10962953333292,[(2, 9658471444),(1, 9658471444)],[3,7,11,15,23,31,43,47,63,71,79,87,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4169046415622,0,17972450908512,[(1, -4517982892454)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4164217179900,0,20477024903091,[(5, 14487707166),(3, -6776974338681)],[7,15,23,31,47,63,71,79,87,95,111,127,223,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,2360494460749,0,12328759514520,[(3, -1365806181228)],[11,15,31,43,47,63,79,95,111,127,223,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,4619485906976,0,25277259475938,[(11, -9035965784908),(7, -1821074908304)],[15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,1645155478155,0,10400778096111,[(5, 7571672812401)],[21,23,31,63,85,87,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1640326242433,0,10381461153223,[(21, 19316942888),(7, 10095563749868)],[23,31,63,87,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,2095594969509,0,12657804788603,[(23, -2276343635380),(15, 12619454687335)],[31,63,95,127,223,255]⟩] (List.replicate 11 (default : Site)))) (HAppend.hAppend [⟨11,271777626874,0,3973892179020,[(11, 8354867335500)],[43,47,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,2530769073101,0,15268849410155,[(43, -11294957231135),(15, 10443584169375)],[47,63,111,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,6878135634,0,125503785353,[(47, 15143345624802),(31, 12532301003250)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,4239525115903,0,22627970090467,[(5, -211436100843)],[69,71,79,85,87,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,4234695880181,0,25127714849324,[(69, 19316942888),(7, -281914801124)],[71,79,87,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,4689964607257,0,30383218149247,[(71, -2276343635380),(15, -352393501405)],[79,95,111,127,223,255]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨17,1715634178436,0,12532406340599,[(69, 10095563749868),(21, -281914801124)],[85,87,95,127,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,1710804942714,0,12508260161989,[(85, 24146178610),(71, 12619454687335),(23, -352393501405)],[87,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,2166073669790,0,15239872524445,[(87, -2731612362456),(79, 15143345624802),(31, -422872201686)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,2601247773382,0,18286091249589,[(79, 12532301003250),(47, -422872201686)],[111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨21,77356835915,0,618854687320,[(111, 17667236562269),(95, 14621017837125),(63, -493350901967)],[127,255]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨22,2088716833875,0,16709734671000,[(95, 541497851405)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,0,0,0,[(223, 16709734671000),(127, 618854687320)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,223]⟩
def initial : Sparse.Cells := [(23, 88, 330148237360770),(22, 28, -313518346547540),(21, 60, 138662731881110),(20, 16, -214782981015839),(19, 28, -328680286386880),(18, 10, -104272043691482),(17, 2, -22512899821996),(16, 9, -216675582694401),(15, 4, -84895612768323),(14, 1, -20054828841992),(13, 16, -2044670720503),(12, 7, -107938001938886),(11, 2, -16653380445958),(10, 9, -112900797184481),(9, 4, -45980068202103),(8, 1, -12271719928748),(7, 5, -120912627877533),(6, 2, -33363115116958),(5, 3, -64014356465847),(4, 1, -19843392741149),(3, 2, -30631502754502),(2, 1, -15325409848695),(1, 1, -15325409848695),(0, 1, -15330239084417)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,3,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,2,[]⟩,⟨15,0,[]⟩,⟨21,1,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨43,1,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08568

namespace NOTTKernel.R08568
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08568

namespace NOTTKernel.R08568
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08568

namespace NOTTKernel.R08568
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08568

namespace NOTTKernel.R08568
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08568

namespace NOTTKernel.R08568
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08568

namespace NOTTKernel.R08568
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,5,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08568
