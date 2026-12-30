#include <iostream>
using namespace std;


/***********************************************************************
unsigned short a = 0xFFFF; // ( = 65535 ( in decimal form ) ) 
++a; //   a = 0;   not 65536

a = 0;
--a;  // ( a != -1    , a  = 65535 )
***********************************************************************/

void reverse_Travelsal_Array()
{
    const size_t SZ = 8;
    char ary[SZ] = { 'A', 'B', 'C', 'D', 
                     'E', 'F', 'G', 'H'  };
    
    for( size_t idx = SZ; idx > 0;  ) {
        --idx;
        cout << idx << ".  " << ary[idx] << endl;
    }
    cout << endl;

    cout << "--------------------------------------------------" << endl;
	size_t idx = 0;


	idx = (SZ-1);
	do {
		cout << idx << ".  " << ary[idx] << endl;
	} while( idx-- > 0 );

    cout << "--------------------------------------------------" << endl;

	idx = SZ;
	while( idx-- > 0 )
	{
		cout << idx << ".  " << ary[idx] << endl;
	}

    cout << endl << endl;
}






void int_circuity_loop()
{
    const int everyN_newLine = 64;
    // const unsigned short TEST_MAX = 256;
    const unsigned short TEST_MAX = 0xFFFF;

    cout << "---------- Int Reverse Circuity [ !!! BEGIN !!! ] ----------" << endl;
    cout << endl;

    /***********************************************************
      Output from 65535(included) to 0(included)
    ***********************************************************/
    int cnt = 0;
    unsigned short num; 
    // num = TEST_MAX;
    num = 0xFF;            // [ 255 -> 0 ] :  total 256 numbers  will be displayed in 4 lines
    do {
        cout << num << " ";
        if ( ++cnt % everyN_newLine == 0 ) {
            cout <<  endl;
        }
    } while( num-- >  0 ); 
    //       num-- >= 0     // will raise  int circuity ( 是迂回!!!  Not OverFlow )  


	cout << endl << endl;
	cout << "-------------------------------------------- Version #1. ---------------------------------------------------" << endl;
	cout << endl;



    /***********************************************************
      Output from 0(included) to 65535(included)
    ***********************************************************/
	// Ver. #1
	cnt = 0;

	// num = 0; 
	num = 0xFF00;  // [ 65280 ~ 65535 ]  :  total 256 numbers  will be displayed in 4 lines

	do {
        cout << num << " ";
        if ( ++cnt % everyN_newLine == 0 ) {
            cout <<  endl;
        }
	} while( num++ != TEST_MAX );


	// Ver. #2
	cout << endl << endl;
	cout << "-------------------------------------------- Version #2. ---------------------------------------------------" << endl;
	cout << endl;
	cnt = 0;

	num = 0xFF00;  // [ 65280 ~ 65535 ] :  total 256 numbers  will be displayed in 4 lines
	// num = 0;

	while( num < TEST_MAX ) {
        cout << (num!=(TEST_MAX-1) ? num++ : ++num ) << " ";
        if ( ++cnt % everyN_newLine == 0 ) {
            cout <<  endl;
        }
	} 

    /***********************************************************
    cout << endl << endl;
    // 256 ~ 1 ( 0 is not printed )
    num = TEST_MAX;
    while( num > 0 )
    {
        cout << --num;
        printf("%d ", num--);
        if ( ++cnt % everyN_newLine == 0 ) {
            cout << endl;
        }
    }
    ***********************************************************/

    cout << endl << endl;
    // 256 ~ 1 ( 0 is not printed )
    /***********************************************************
    for( num = TEST_MAX; num > 0; ) {
        cout << num--;
        if ( ++cnt % everyN_newLine == 0 ) {
            cout << endl;
        }
    }
    ***********************************************************/


    /***********************************************************

    Conclusion :
            do {} while ( conditon );         [ It Does a GOOD Job ]
            while( conditon ) {}              [ FAILED ]
            for( ... ; ... ; ... ) {}         [ FAILED ]

    ***********************************************************/


    cout << "---------- Int Reverse Circuity [ !!! END !!! ] ----------" << endl;
    cout << endl;

}




int main()
{
    reverse_Travelsal_Array();
    int_circuity_loop();

    return 0;
}


