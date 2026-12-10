package views;

import javax.sound.midi.MidiChannel;
import javax.sound.midi.MidiMessage;
import javax.sound.midi.MidiSystem;
import javax.sound.midi.MidiUnavailableException;
import javax.sound.midi.Receiver;
import javax.sound.midi.ShortMessage;
import javax.sound.midi.Synthesizer;

import controllers.QuestionController;

/**
 * MidiReceiver is responsible for handling the input received
 * from the Midi Keyboard.
 * 
 * @author Group 3: Jamie Chisholm, Kenzie MacIntyre, Jasmine Schaus, Lauren Smith, and Tegan Warren
 * @version December 2nd, 2024
 */
public class MidiReceiver implements Receiver{

    private MidiChannel midiChannel;

    /**
     * The send method overrides the provided send method from Receiver.
     * It facilitates sending a MIDI message.
     * @param msg a Midi message to send
     * @param timeStamp the time the message is sent
     */
    @Override
    public void send(MidiMessage msg, long timeStamp) {
        //For toggling sound
        Synthesizer synthesizer;
        try {
            synthesizer = MidiSystem.getSynthesizer();
            synthesizer.open();
            midiChannel = synthesizer.getChannels()[0];
        } catch (MidiUnavailableException e) {
            e.printStackTrace();
        }
       
        ShortMessage message = (ShortMessage) msg; //ShortMessage has option to read message data (note int value is data1, velocity is data2)
      
        try{
            if (message.getData2() == 0){
                midiChannel.noteOff(message.getData1());
                QuestionController.removeFromTotalPressed(Integer.toString(message.getData1()-48));
            }
            else if(message.getData2() != 0){ //If the key is being pressed
                QuestionController.addToTotalPressed(Integer.toString(message.getData1()-48));

                if (!QuestionController.isMuted){ //If they user did not mute it, play the note
                    midiChannel.noteOn(message.getData1(), 100);
                }
            }
            
        } catch (Exception e){
            e.printStackTrace();
        }        
    }

    /**
     * The close method overrides the provided close method from Receiver.
     * It faciliates closing the Receiver.
     */
    @Override
    public void close() {
    }
}
