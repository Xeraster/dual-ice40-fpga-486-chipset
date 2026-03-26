//compile with g++ loggetter.cpp then run with ./a.out or whatever. file input is filename and you have to change the source code to change the input file
//LOGIC ANALYZER CHANNEL 1 HAS TO BE CLOCK AND CHANNEL 2 HAS TO BE DATA AND THERE NEED TO BE 8 CHANNELS SO IT CAN BE READ BYTE-BY-BYTE
//AUX port SCL = fpga 1 clock. AXU port SDA = fpga 1 data
//USB port 1.1 d+ = fpga 0 clock. USB 1.1 port d- = fpga 0 data
#include <iostream>
#include <fstream>
#include <iomanip>

using namespace std;

bool datab[1080];
int boolCount = 0;
bool alreadyPrinted = false;
bool lastClockState = false;
int timesSoFar = 0;

//0 for fpga0. 1 for fpga1. it matters
int mode = 1;

void loop(bool clock, bool dataz);

string stringSoFar;

int main(int argc, char *argv[]) {
    stringSoFar = "";
    std::string filename = "fpga11.bin"; // Change this to your file name
    if (argc > 1 && (argv[1][0] == '0' || argv[1][0] == '1'))
    {
      if (argv[1][0] == '0')
      {
        mode = 0;
        filename = "fpga00.bin";
        cout << "setting mode to 0 and file to fpga00.bin" << endl;

      }
      else if (argv[1][0] == '1')
      {
        mode = 1;
        filename = "fpga11.bin";
        cout << "setting mode to 1 and file to fpga11.bin" << endl;
      }
      else
      {
        cout << "error: invalid argument. Using defaults." << endl;
      }
    }
    else
    {
      cout << "no arg given, using default. argc = " << to_string(argc) << endl;
      if (argc > 1)
      {
        cout << "argv[1] = " << argv[1] << endl;
      }
    }

    // Open the file in binary mode
    std::ifstream file(filename, std::ios::binary);
    
    if (!file) {
        std::cerr << "Error: Could not open file: " << filename << std::endl;
        return 1;
    }

    char byte;
    bool odd = false;
    while (file.read(reinterpret_cast<char*>(&byte), 1)) {
        if (!odd)
        {
          string idk = to_string(byte);
        //cout << idk << " ";
        bool clock = idk == "3" || idk == "1";
        bool dataz = idk == "2" || idk == "3";
        loop(clock, dataz);
        }

        //skip every other byte because it poops out 2 bytes per entry even if set on 8 bit mode
        odd = !odd;
        // Print each byte as two-digit hex
        //std::cout << std::hex << std::setw(2) << std::setfill('0') << static_cast<int>(byte) << " ";
        /*if (clock)
        {
          cout << "clock=" << clock << " data=" << dataz << endl;
        }*/
        //loop(clock, dataz);
    }

    cout << endl << "it's done" << endl;
    cout << "timesSoFar=" << to_string(timesSoFar) << endl;
    cout << "boolCount=" << to_string(boolCount) << endl;
    file.close();
    return 0;
}
void loop(bool clock, bool dataz) {
  //int clockState = digitalRead(CLOCK_PIN);

  // Detect rising edge: last = LOW, current = HIGH
  if (lastClockState && !clock && boolCount <= 1072) {
    datab[boolCount] = dataz;
    //cout << "setting datab to " << to_string(dataz) << endl;
    if (timesSoFar % 67 != 0)
    {
      boolCount++;
    }
    timesSoFar++;
  }

  if (boolCount > 1071 && !alreadyPrinted)
  {
    alreadyPrinted = true;
    cout << "printing results:" << endl;
    for (int i = 0; i < 1071; i++)
    {
      if (mode == 1)
      {
        if (i % 67 == 3 || i % 67 == 35 || i % 67 == 51)
        {
          //cout << " ";
          stringSoFar += " "; 
        }
        else if (i % 67 == 0 && i != 0)
        {
          //cout << endl;
          //format and print the parsed string
          cout << stringSoFar << endl;
          stringSoFar = "";//clear the string
        }
      }
      else if (mode == 0)
      {
        if (i % 67 == 32)
        {
          //cout << " ";
          stringSoFar = string(stringSoFar.rbegin(), stringSoFar.rend());
          unsigned long addressNum = stoul(stringSoFar, 0, 2);
          stringSoFar += " (";
          stringSoFar += to_string(addressNum);
          stringSoFar += ")";
          stringSoFar += " ";
        }
        else if (i % 67 == 40)
        {
          //seperate the BE0-3 and TE0-3 in the console with a space to make it easier to see at a glance
          stringSoFar += " ";
        }
        else if (i % 67 == 0 && i != 0)
        {
          //cout << endl;
          //format and print the parsed string
          cout << stringSoFar << endl;
          stringSoFar = "";//clear the string
        }
      }

      if (datab[i] == true)
      {
        //cout << "1";
        stringSoFar += "1";
      }
      else
      {
        //cout << "0";
        stringSoFar += "0";
      }
    }
    boolCount++;
  }

  lastClockState = clock;
}