Submodule ( mctal2E_mod ) mctal2E_smod
!
  Implicit None
!
Contains
!
!****************************************************************************************************
!
!****************************************************************************************************
!
  Module Procedure Generate_Data
!
     Use coeff_data_mod
     Use mcnp_data_mod
     Use h_data_mod
     Use e_data_mod
!
     Integer(KIND=ikind) :: organ, gender
     Type ( Coeff_Data ) :: CD
     Type ( MCNP_Data )  :: MD
     Type ( H_Data )     :: HD
     Type ( E_Data )     :: ED
!
     Success = .false.
!
     Call CD%Get_Coeff_Data ( DIR,                      debug )
     Call MD%Get_MCNP_Data  ( FILE, CD,     Base_Tally, debug )
!
     If ( HD%Generate_Data  ( DIR, FILE, Base_Tally, debug )  .and.  ED%Generate_Data  ( DIR, FILE, EFFFILE, Base_Tally, debug ) ) Then
!
        EFFD%Number_Genders = CD%get_Number_Genders()
        EFFD%Number_Organs  = ED%get_Number_Eff_Organs()
!
        Allocate ( EFFD%Gender_Name(EFFD%get_Number_Genders()) )
        Do gender = 1, EFFD%get_Number_Genders()
           EFFD%Gender_Name(gender) = CD%get_Gender_Name(gender)
        End Do
!
        Allocate ( EFFD%Organ_Name(0:EFFD%get_Number_Organs(),EFFD%get_Number_Genders()) )
        Do gender = 1, EFFD%get_Number_Genders()
           EFFD%Organ_Name(0,gender) = 'Total '
           Do organ = 1, EFFD%get_Number_Organs()
              EFFD%Organ_Name(organ,gender) = ED%get_Eff_Organ_Name(organ,gender)
           End Do
        End Do
!
        Allocate ( EFFD%E_Mean(0:EFFD%get_Number_Organs(),EFFD%get_Number_Genders()) )
        Allocate ( EFFD%E_STD (0:EFFD%get_Number_Organs(),EFFD%get_Number_Genders()) )
        Do gender = 1, EFFD%get_Number_Genders()
           EFFD%E_Mean(0,gender) = p2m * ED%get_E_Mean(gender)
           EFFD%E_STD (0,gender) = p2m * ED%get_E_STD (gender)
           Do organ = 1, EFFD%get_Number_Organs()
              EFFD%E_Mean(organ,gender) = p2m * ED%get_E_Organ_Mean(organ,gender)
              EFFD%E_STD (organ,gender) = p2m * ED%get_E_Organ_STD (organ,gender)
           End Do
        End Do
!
        Success = .true.
!
     Else
!
        Write (*,*) 'HD%Generate_Data or ED%Generate_Data Error'
!
     End If
!
  End Procedure Generate_Data
!
!****************************************************************************************************
!
!****************************************************************************************************
!
  Module Procedure get_Number_Organs
     num = EFFD%Number_Organs
  End    Procedure get_Number_Organs
!
  Module Procedure get_Number_Genders
     num = EFFD%Number_Genders
  End    Procedure get_Number_Genders
!
!****************************************************************************************************
!
!****************************************************************************************************
!
  Module Procedure get_E_Mean_array
     array = EFFD%E_Mean
  End    Procedure get_E_Mean_array
!
  Module Procedure get_E_Mean_element
     element = EFFD%E_Mean(organ,gender)
  End    Procedure get_E_Mean_element
!
!****************************************************************************************************
!
!****************************************************************************************************
!
  Module Procedure get_E_STD_array
     array = EFFD%E_STD
  End    Procedure get_E_STD_array
!
  Module Procedure get_E_STD_element
     element = EFFD%E_STD(organ,gender)
  End    Procedure get_E_STD_element
!
!****************************************************************************************************
!
!****************************************************************************************************
!
  Module Procedure get_Organ_Name_array
     array = EFFD%Organ_Name
  End    Procedure get_Organ_Name_array
!
  Module Procedure get_Organ_Name_element
     element = EFFD%Organ_Name(organ,gender)
  End    Procedure get_Organ_Name_element
!
!****************************************************************************************************
!
!****************************************************************************************************
!
  Module Procedure get_Gender_Name_array
     array = EFFD%Gender_Name
  End    Procedure get_Gender_Name_array
!
  Module Procedure get_Gender_Name_element
     element = EFFD%Gender_Name(gender)
  End    Procedure get_Gender_Name_element
!
End Submodule mctal2E_smod
