import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09127
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,69],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10100000000001,[],[[511838715212000000000,5,1,3],[82016295895800000,4,4,5],[43339991629150000,7,5,6],[21794995814580000000,1,7],[2166999581458000000000,5,6,7],[125000000000000000,1,0],[125000000000000000,1,1],[125000000000000000,1,2],[125000000000000000,1,3],[125000000000000000,1,4],[125000000000000000,1,5],[125000000000000000,1,6]]⟩
def wire : List Int := (([8,7,-19106282896683,29,0,0,0,2778838296667,0,0,1,1,0,2766338296667,0,1,0,12500000000,2,1,0,1742660866243,0,1,0,1036177430424,3,2,1,1730160866243,0,2,2,25000000000,1,2072354860848,5,2,1,6057761233481,0,1,1,-6582845873628,7,3,1,5021583803057] ++ ([0,2,5,3108532291272,3,-9874268810442,11,3,1,2229499581455,0,1,3,-1498016145636,15,4,1,5580630381682,0,2,11,-13404523200908,7,-2236186314500,21,3,1,5165390411111,0,1,5,2677112467110,23,4,1,4129212980687,0,2,21,4144709721696,7,3569483289480,31,5,1,4688259559312,0,2] ++ [23,-2795232893125,15,4461854111850,47,5,1,917370822371,0,1,15,23316297796555,63,6,1,25000000001,0,2,47,5354224934220,31,27979557355866,69,3,1,6045261233480,0,1,5,37500000003,71,4,1,5009083803056,0,2,69,4144709721696,7,50000000004,79,5,1,5568130381681,0,2,71,-2795232893125])) ++ ([15,62500000005,85,4,1,5152890411110,0,2,69,3569483289480,21,50000000004,87,5,1,4116712980686,0,3,85,5180887152120,71,4461854111850,23,62500000005,95,6,1,4675759559311,0,3,87,-3354279471750,79,5354224934220,31,75000000006,111,6,1,904870822370,0,2,79,27979557355866,47,75000000006,127,7] ++ ([1,12500000000,0,3,111,6246595756590,95,32642816915177,63,87500000007,197,4,1,6032761233480,0,1,69,50000000000,199,5,1,4996583803056,0,2,197,5180887152120,71,62500000000,207,6,1,5555630381681,0,2,199,-3354279471750,79,75000000000,213,5,1,5140390411110,0,2,197,4461854111850,85,62500000000] ++ [215,6,1,4104212980686,0,3,213,6217064582544,199,5354224934220,87,75000000000,223,7,1,4663259559311,0,3,215,-3913326050375,207,6246595756590,95,87500000000,239,7,1,892370822370,0,2,207,32642816915177,111,87500000000,255,8,1,0,0,3,239,7138966578960,223,37306076474488,127,100000000000])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,197,199,207,213,215,223,239,255],29,255,-19106282896683,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2778838296667,0,15016660814662,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,197,199,207,213,215,223,239,255]⟩] (HAppend.hAppend [⟨1,2766338296667,0,16027838245086,[(0, 12500000000)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,197,199,207,213,215,223,239,255]⟩] [⟨2,1742660866243,0,13980483384238,[(0, 1036177430424)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩])) (HAppend.hAppend [⟨3,1730160866243,0,13955483384238,[(2, 25000000000),(1, 2072354860848)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,6057761233481,0,29730368707554,[(1, -6582845873628)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,197,199,207,213,215,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5021583803057,0,26621836416282,[(5, 3108532291272),(3, -9874268810442)],[7,15,23,31,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,2229499581455,0,15453499529874,[(3, -1498016145636)],[11,15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,5580630381682,0,28858022730782,[(11, -13404523200908),(7, -2236186314500)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,5165390411111,0,29516534184444,[(5, 2677112467110)],[21,23,31,63,85,87,95,127,213,215,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4129212980687,0,25371824462748,[(21, 4144709721696),(7, 3569483289480)],[23,31,63,87,95,127,215,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4688259559312,0,28167057355873,[(23, -2795232893125),(15, 4461854111850)],[31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,917370822371,0,5541724934227,[(15, 23316297796555)],[47,63,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,25000000001,0,187500000007,[(47, 5354224934220),(31, 27979557355866)],[63,127,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,6045261233480,0,35675629941027,[(5, 37500000003)],[69,71,79,85,87,95,111,127,197,199,207,213,215,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨14,5009083803056,0,31530920219331,[(69, 4144709721696),(7, 50000000004)],[71,79,87,95,111,127,199,207,215,223,239,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,5568130381681,0,34326153112456,[(71, -2795232893125),(15, 62500000005)],[79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,5152890411110,0,34569424595547,[(69, 3569483289480),(21, 50000000004)],[85,87,95,127,213,215,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,4116712980686,0,29388537443427,[(85, 5180887152120),(71, 4461854111850),(23, 62500000005)],[87,95,127,215,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,4675759559311,0,32742816915177,[(87, -3354279471750),(79, 5354224934220),(31, 75000000006)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,904870822370,0,6346595756590,[(79, 27979557355866),(47, 75000000006)],[111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,12500000000,0,100000000000,[(111, 6246595756590),(95, 32642816915177),(63, 87500000007)],[127,255]⟩]) (HAppend.hAppend (List.replicate 69 (default : Site)) [⟨21,6032761233480,0,41608391174507,[(69, 50000000000)],[197,199,207,213,215,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨22,4996583803056,0,36427504022387,[(197, 5180887152120),(71, 62500000000)],[199,207,215,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,5555630381681,0,39781783494137,[(199, -3354279471750),(79, 75000000000)],[207,223,239,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨24,5140390411110,0,39609815006657,[(197, 4461854111850),(85, 62500000000)],[213,215,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,4104212980686,0,33392750424113,[(213, 6217064582544),(199, 5354224934220),(87, 75000000000)],[215,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,4663259559311,0,37306076474488,[(215, -3913326050375),(207, 6246595756590),(95, 87500000000)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,892370822370,0,7138966578960,[(207, 32642816915177),(111, 87500000000)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,0,0,0,[(239, 7138966578960),(223, 37306076474488),(127, 100000000000)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,197,199,207,213,215,223,239]⟩
def initial : Sparse.Cells := [(28, 144, 1408082501250603),(27, 28, 25932663702241),(26, 60, -1381051872536808),(25, 18, -339552028290620),(24, 3, -66021436442483),(23, 14, -393541582591346),(22, 5, -118885828268805),(21, 1, -25589128770308),(20, 56, 319346057405010),(19, 14, -38750190518891),(18, 28, -667420733340352),(17, 10, -200817081998064),(16, 2, -45019161784025),(15, 9, -258559356963791),(14, 4, -98727586650617),(13, 1, -25639128770308),(12, 14, 22840767046939),(11, 5, -32381849757924),(10, 9, -223364524069031),(9, 4, -85529524315082),(8, 1, -22999516303201),(7, 5, -148963338740699),(6, 2, -38062565793366),(5, 3, -77383167602017),(4, 1, -25676628770311),(3, 2, -35066533502094),(2, 1, -18070105466259),(1, 1, -19093782896683),(0, 1, -19106282896683)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,2,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,1,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨197,0,[]⟩,⟨199,0,[]⟩,⟨207,0,[]⟩,⟨213,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09127

namespace NOTTKernel.R09127
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09127

namespace NOTTKernel.R09127
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09127

namespace NOTTKernel.R09127
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09127

namespace NOTTKernel.R09127
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09127

namespace NOTTKernel.R09127
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09127

namespace NOTTKernel.R09127
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,69],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09127
