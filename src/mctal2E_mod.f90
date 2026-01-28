Module mctal2E_mod
!
  Use kind_parameters_mod
!
  Implicit None
!
  Private
  Public MCTAL2E_Data
!
  Type MCTAL2E_Data
!
     Private
!
     Integer(KIND=ikind)                            :: Number_Organs, Number_Genders
     Real(KIND=rkind),  Allocatable, Dimension(:,:) :: E_Mean, E_STD                       ! 0:Number_Organs, Number_Genders
     Character(LEN=16), Allocatable, Dimension(:,:) :: Organ_Name                          ! 0:Number_Organs, Number_Genders
     Character(LEN=6),  Allocatable, Dimension(  :) :: Gender_Name                         !                  Number_Genders
!
   Contains
!
     Procedure, Public  :: Generate_Data
!
     Procedure, Public  :: get_Number_Organs
     Procedure, Public  :: get_Number_Genders
!
     Procedure, Private ::                     get_E_Mean_array,    get_E_Mean_element
     Generic,   Public  :: get_E_Mean       => get_E_Mean_array,    get_E_Mean_element
!
     Procedure, Private ::                     get_E_STD_array,     get_E_STD_element
     Generic,   Public  :: get_E_STD        => get_E_STD_array,     get_E_STD_element
!
     Procedure, Private ::                     get_Organ_Name_array,  get_Organ_Name_element
     Generic,   Public  :: get_Organ_Name   => get_Organ_Name_array,  get_Organ_Name_element
!
     Procedure, Private ::                     get_Gender_Name_array, get_Gender_Name_element
     Generic,   Public  :: get_Gender_Name  => get_Gender_Name_array, get_Gender_Name_element
!
  End type MCTAL2E_Data
!
  Real(KIND=rkind), Parameter               :: p2m = 1.0e-9   ! Convert pSv to mSv
!
  Interface
!
!
!
     Module Function Generate_Data ( EFFD, DIR, FILE, EFFFILE, Base_Tally, debug ) Result ( Success )
       Implicit None
       Class ( MCTAL2E_Data ),                      Intent(inout) :: EFFD
       Character(LEN=*),                            Intent(in)    :: DIR, FILE
       Character(LEN=*), Allocatable, Dimension(:), Intent(in)    :: EFFFILE
       Integer(KIND=ikind),                         Intent(in)    :: Base_Tally
       Logical,                                     Intent(in)    :: debug
       Logical                                                    :: Success
     End Function Generate_Data
!
!
!
     Module Function get_Number_Organs ( EFFD ) Result ( num )
       Implicit None
       Class ( MCTAL2E_Data ), Intent(in) :: EFFD
       Integer(KIND=ikind)                :: num
     End Function get_Number_Organs
!
     Module Function get_Number_Genders ( EFFD ) Result ( num )
       Implicit None
       Class ( MCTAL2E_Data ), Intent(in) :: EFFD
       Integer(KIND=ikind)                :: num
     End Function get_Number_Genders
!
!
!
     Module Function get_E_Mean_array ( EFFD ) Result ( array )
       Implicit None
       Class ( MCTAL2E_Data ),            Intent(in) :: EFFD
       Real(KIND=rkind), Allocatable, Dimension(:,:) :: array
     End Function get_E_Mean_array
!
     Module Function get_E_Mean_element ( EFFD, organ, gender ) Result ( element )
       Implicit None
       Class ( MCTAL2E_Data ), Intent(in) :: EFFD
       Integer(KIND=ikind),    Intent(in) :: organ, gender
       Real(KIND=rkind)                   :: element
     End Function get_E_Mean_element
!
!
!
     Module Function get_E_STD_array ( EFFD ) Result ( array )
       Implicit None
       Class ( MCTAL2E_Data ),            Intent(in) :: EFFD
       Real(KIND=rkind), Allocatable, Dimension(:,:) :: array
     End Function get_E_STD_array
!
     Module Function get_E_STD_element ( EFFD, organ, gender ) Result ( element )
       Implicit None
       Class ( MCTAL2E_Data ), Intent(in) :: EFFD
       Integer(KIND=ikind),    Intent(in) :: organ, gender
       Real(KIND=rkind)                   :: element
     End Function get_E_STD_element
!
!
!
     Module Function get_Organ_Name_array ( EFFD ) Result ( array )
       Implicit None
       Class ( MCTAL2E_Data ),            Intent(in) :: EFFD
       Character(LEN=8), Allocatable, Dimension(:,:) :: array
     End Function get_Organ_Name_array
!
     Module Function get_Organ_Name_element ( EFFD, organ, gender ) Result ( element )
       Implicit None
       Class ( MCTAL2E_Data ), Intent(in) :: EFFD
       Integer(KIND=ikind),    Intent(in) :: organ, gender
       Character(LEN=8)                   :: element
     End Function get_Organ_Name_element
!
!
!
     Module Function get_Gender_Name_array ( EFFD ) Result ( array )
       Implicit None
       Class ( MCTAL2E_Data ),          Intent(in) :: EFFD
       Character(LEN=6), Allocatable, Dimension(:) :: array
     End Function get_Gender_Name_array
!
     Module Function get_Gender_Name_element ( EFFD, gender ) Result ( element )
       Implicit None
       Class ( MCTAL2E_Data ), Intent(in) :: EFFD
       Integer(KIND=ikind),    Intent(in) :: gender
       Character(LEN=6)                   :: element
     End Function get_Gender_Name_element
!
  End Interface
!
End Module mctal2E_mod
