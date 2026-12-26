import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01072
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,13,55],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003289962775,[],[[288659951292500000,0,1,2],[43577015111500000,0,3,4],[422048737717200000,0,4,5],[134437129523700000,0,6,7],[55638583177500000,4,1,2],[27819291588750000000,25,7,20,173],[4112453470000000,1,0],[4112453470000000,1,1],[4112453470000000,1,2],[4112453470000000,1,3],[4112453470000000,1,4],[4112453470000000,1,5],[4112453470000000,1,6],[4112453470000000,1,7]]⟩
def wire : List Int := (([8,4,-7581306282621,24,0,0,0,600180683103,0,0,1,1,1,640274326310,0,1,0,-40093643207,2,1,1,2878717428,0,1,0,597301965675,3,2,1,42972360635,0,2,2,-80187286414,1,1194603931350,5,2,1,1155744024185,0,1,1,1855660117175,7,3,1,558442058510] ++ [0,2,5,1791905897025,3,-1546409093625,9,2,1,639863080963,0,1,1,822490694,11,3,1,42561115288,0,2,9,1791905897025,3,1233736041,13,3,1,1155332778838,0,2,9,1340190419300,5,1233736041,15,4,1,558030813163,0,3,13,2389207862700,11,-2061878791500,7,1644981388,23,4]) ++ ([1,558030813163,0,1,7,437415132503,31,5,1,557619567816,0,2,23,2056226735,15,2056226735,39,4,1,558030813163,0,1,7,4222132358560,47,5,1,557619567816,0,2,39,2056226735,15,4222543603907,55,5,1,557619567816,0,2,39,437826377850,23,2056226735,63,6,1,557208322469] ++ ([0,3,55,2467472082,47,2467472082,31,2467472082,77,4,1,1154921533491,0,1,13,1644981388,79,5,1,557619567816,0,2,77,2986509828375,15,2056226735,95,6,1,557208322469,0,2,79,2467472082,31,2467472082,111,6,1,557208322469,0,2,79,4222954849254,47,2467472082,127,7] ++ [1,556797077122,0,3,111,2878717429,95,2878717429,63,2878717429,183,6,1,822490694,0,1,55,4685153757969,191,7,1,411245347,0,2,183,2878717429,63,5241950835091,255,8,1,0,0,2,191,3289962776,127,4454376616976])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,183,191,255],24,255,-7581306282621,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,600180683103,0,2918248657024,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,183,191,255]⟩] [⟨1,640274326310,0,3595737909113,[(0, -40093643207)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,183,191,255]⟩]) (HAppend.hAppend [⟨2,2878717428,0,2320946691349,[(0, 597301965675)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩] (HAppend.hAppend [⟨3,42972360635,0,2401133977763,[(2, -80187286414),(1, 1194603931350)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,1155744024185,0,6255329911635,[(1, 1855660117175)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,558442058510,0,4463424014610,[(5, 1791905897025),(3, -1546409093625)],[7,15,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,639863080963,0,4191806138747,[(1, 822490694)],[9,11,13,15,31,47,63,77,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,42561115288,0,2399900241722,[(9, 1791905897025),(3, 1233736041)],[11,15,31,47,63,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,1155332778838,0,6850986895922,[(9, 1340190419300),(5, 1233736041)],[13,15,31,47,63,77,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,558030813163,0,4461779033222,[(13, 2389207862700),(11, -2061878791500),(7, 1644981388)],[15,31,47,63,79,95,111,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,558030813163,0,4461779033222,[(7, 437415132503)],[23,31,55,63,95,127,183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,557619567816,0,4459722806487,[(23, 2056226735),(15, 2056226735)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,558030813163,0,4461779033222,[(7, 4222132358560)],[39,47,55,63,111,127,183,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,557619567816,0,4459722806487,[(39, 2056226735),(15, 4222543603907)],[47,63,111,127,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,557619567816,0,4459722806487,[(39, 437826377850),(23, 2056226735)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,557208322469,0,4457255334405,[(55, 2467472082),(47, 2467472082),(31, 2467472082)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨16,1154921533491,0,7446232634862,[(13, 1644981388)],[77,79,95,111,127,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,557619567816,0,4459722806487,[(77, 2986509828375),(15, 2056226735)],[79,95,111,127,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,557208322469,0,4457255334405,[(79, 2467472082),(31, 2467472082)],[95,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,557208322469,0,4457255334405,[(79, 4222954849254),(47, 2467472082)],[111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,556797077122,0,4454376616976,[(111, 2878717429),(95, 2878717429),(63, 2878717429)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 55 (default : Site)) (HAppend.hAppend [⟨21,822490694,0,6168680205,[(55, 4685153757969)],[183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨22,411245347,0,3289962776,[(183, 2878717429),(63, 5241950835091)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨23,0,0,0,[(191, 3289962776),(127, 4454376616976)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,183,191]⟩
def initial : Sparse.Cells := [(23, 104, 33355417808087),(22, 34, 23366408017633),(21, 6, 2293933441326),(20, 70, -301929212132250),(19, 21, -44544188387099),(18, 21, -131867112854366),(17, 10, -59374143809003),(16, 2, -12041603125670),(15, 28, -125719421110815),(14, 6, -25816989106488),(13, 11, -27426735263538),(12, 3, -7891242621036),(11, 11, -72544785959085),(10, 3, -19245394299207),(9, 8, -53322010153963),(8, 2, -12044893088446),(7, 3, -19317191663865),(6, 1, -7620577435134),(5, 3, -20557639696716),(4, 1, -5765739808653),(3, 2, -13490987597838),(2, 1, -6984004316946),(1, 1, -7621399925828),(0, 1, -7581306282621)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,86,[]⟩]
def batchB001 : List Choice := [⟨2,180,[]⟩]
def batchB002 : List Choice := [⟨3,68,[]⟩,⟨5,9,[]⟩,⟨7,16,[]⟩]
def batchB005 : List Choice := [⟨9,22,[]⟩,⟨11,14,[]⟩,⟨13,6,[]⟩,⟨15,8,[]⟩,⟨23,6,[]⟩,⟨31,3,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨77,3,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB005))⟩
end NOTTKernel.R01072

namespace NOTTKernel.R01072
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01072

namespace NOTTKernel.R01072
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01072

namespace NOTTKernel.R01072
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01072

namespace NOTTKernel.R01072
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01072

namespace NOTTKernel.R01072
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(4503599627370496, 18, 420229655474781511722877552614922523805359982334498523908325071871961731327565847306303973789188699517020287287085518724619693211187700023958118587836612340228483533092217066191040109832258824652025190497097498296993618746167285802452246156395951509207063998643413909636887957089492519375241180914288903774299485617102752123083630454412100660198615116556087126099233647959316978135133535107079795723738347257419966040386429576505853728222934663598981932370782263045901814244834408885014907827992816442632127389965971354698302544873964432970476951958662636534190848363737002030565499581124528358655716016295420510092312599)] 13 517439297556710946293322861739284520507394)]
theorem rootB001 : Sparse.beginGate view 2 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(9007199254740992, 9, 119586963875861259703108626902228007879915480472502744880435649405662625899787224743512880815584338133479171069506927337830323089044098718219383142326077569808157426782294031000192352514617980471452150372904667259687746263818271403660460171987152835802399981456907742639076817778091196058933521823089236223947710487)] 1 95),(Sparse.frame 126 [(9007199254740992, 18, 5954017830288947681587401752595096131541579609580044441221709370366948448987596653394581407008457094975701647799544580964091142033431676089246048340412026034900672684933823535605487098908019054855088997906031043815594353293065654045204460734435504396230819604430386000222791360932129730456813337992990507872264999859711457728418489397845925398509685281755238685326811454479973888404801810134830820950930760022736929150122002848014824227320080434821403193295583908074211558438761558847135280719701875116460843103212397125779071491988960001818249292819652646152615052328817274788817788350778470132079967979788577083523720732704791)] 3 398620703),(Sparse.frame 127 [(4503599627370496, 18, 420229655474781511722877552614922523805359982334498523908325071871961731327565847306303973789188699517020287287085518724619693211187700023958118587836612340228483533092217066191040109832258824652025190497097498296993618746167285802452246156395951509207063998643413909636887957089492519375241180914288903774299485617102752123083630454412100660198615116556087126099233647959316978135133535107079795723738347257419966040386429576505853728222934663598981932370782263045901814244834408885014907827992816442632127389965971354698302544873964432970476951958662636534190848363737002030565499581124528358655716016295420510092312599)] 12 252655907010112766744786553583635019779)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 [] sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 [] sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 [] [] 180 :=
  FilterStep.segment view sB001P00000_1 96 [] [] 84 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R01072

namespace NOTTKernel.R01072
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R01072

namespace NOTTKernel.R01072
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01072

namespace NOTTKernel.R01072
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01072

namespace NOTTKernel.R01072
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB005))
end NOTTKernel.R01072

namespace NOTTKernel.R01072
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,13,55],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01072
