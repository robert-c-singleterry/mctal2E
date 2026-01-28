Program mctal2e
!
  Use kind_parameters_mod
  Use command_line_argument_data_mod
  Use mctal2E_mod
!
  Implicit None
!
  Integer(KIND=ikind)                            :: organ, gender, tally
  Character(LEN=1024)                            :: DIR, FILE, ctally
  Character(LEN=1024), Allocatable, Dimension(:) :: EFFFILE
  Logical                                        :: dexists, fexists, debug = .false.
!
  Type ( Command_Line_Argument_Data )            :: CLAD
  Type ( MCTAL2E_Data )                          :: EFFD
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
! Get coeff directory
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  If ( CLAD%Command_Line_Argument ( 1, DIR ) ) Then
     Error Stop "Abort mctal2E - Command Line Argument Error for argument 1"
  Else
     FILE = trim(DIR) // 'Al27.csv'
     Inquire ( file=FILE, exist=dexists )
     If ( .not. dexists ) Then
        Write (*,'(2a)') 'Sato Coeffs do not exist at ', trim(DIR)
        Write (*,'(a)') '   % mctal2E <Sato coeff directory> <MCTAL file name> <base tally number> <male effective.dat> <female effective.dat>'
        Error Stop "Abort mctal2E"
     End If
  End If
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
! Get MCTAL file name
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  If ( CLAD%Command_Line_Argument ( 2, FILE ) ) Then
     Error Stop "Abort mctal2E - Command Line Argument Error for argument 2"
  Else
     Inquire ( file=FILE, exist=fexists )
     If ( .not. fexists ) Then
        Write (*,'(2a)') 'MCTAL file does not exist ', trim(FILE)
        Write (*,'(a)') '   % mctal2E <Sato coeff directory> <MCTAL file name> <base tally number> <male effective.dat> <female effective.dat>'
        Error Stop "Abort mctal2E"
     End If
  End If
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
! Get MCTAL tally bin number if multiple bins are in the MCNP file
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  If ( CLAD%Command_Line_Argument ( 3, ctally ) ) Then
     Write (*,'(a)') '   % mctal2E <Sato coeff directory> <MCTAL file name> <base tally number> <male effective.dat> <female effective.dat>'
     Error Stop "Abort mctal2E - Command Line Argument Error for argument 3"
  Else
     Read ( ctally, * ) tally
     Write (*,'(a,i9)') 'Reading tally base: ', tally
  End If
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
! Get the male effective.dat file
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Allocate ( EFFFILE(2) )
  If ( CLAD%Command_Line_Argument ( 4, EFFFILE(1) ) ) Then
     If ( len_trim(EFFFILE(1)) .eq. 0 ) Then
        EFFFILE(1) = '/data/raadtool_Static_Data/MAX_1002/effective.dat'
     Else
        Write (*,'(a)') '   % mctal2E <Sato coeff directory> <MCTAL file name> <base tally number> <male effective.dat> <female effective.dat>'
        Error Stop "Abort mctal2E - Command Line Argument Error for argument 4"
     End If
  End If
  Write (*,'(2a)') 'Male   effective.dat file (organ weights): ', trim(EFFFILE(1))
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
! Get the female effective.dat file
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  If ( CLAD%Command_Line_Argument ( 5, EFFFILE(2) ) ) Then
     If ( len_trim(EFFFILE(2)) .eq. 0 ) Then
        EFFFILE(2) = '/data/raadtool_Static_Data/FAX_1002/effective.dat'
     Else
        Write (*,'(a)') '   % mctal2E <Sato coeff directory> <MCTAL file name> <base tally number> <male effective.dat> <female effective.dat>'
        Error Stop "Abort mctal2E - Command Line Argument Error for argument 5"
     End If
  End If
  Write (*,'(2a)') 'Female effective.dat file (organ weights): ', trim(EFFFILE(2))
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
! Generate Effective dose data
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  If ( EFFD%Generate_Data ( DIR, FILE, EFFFILE, tally, debug ) ) Then
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
! If successful, write out the data
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
     Write (*,*)
     Write (*,1)
     Do organ = 0, EFFD%get_Number_Organs()
        Write (*,2) ( EFFD%get_Gender_Name(gender), EFFD%get_Organ_Name(organ,gender), EFFD%get_E_Mean(organ,gender), EFFD%get_E_STD(organ,gender), gender=1,EFFD%get_Number_Genders() )
     End Do
!
  Else
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
! If unsuccessful, write out an error
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
     Write (*,*) 'An error occurred EFFD%Generate_Data - Abort mctal2E'
     Error Stop "Program Abort"
!
  End If
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
! Format Statements
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!           123456 1234567890123456 12345678901234 12345678901234 xxxxx 123456 1234567890123456 12345678901234 12345678901234 
1 Format ( 'Gender   Organ Name      E Mean (mSv)     E STD             Gender   Organ Name      E Mean (mSv)     E STD' )
2 Format (  a6,1x, a16,1x,          1pe14.7,1x,    1pe14.7,1x,    5x,1x,a6,1x, a16,1x,          1pe14.7,1x,    1pe14.7   )
!
End Program mctal2e
