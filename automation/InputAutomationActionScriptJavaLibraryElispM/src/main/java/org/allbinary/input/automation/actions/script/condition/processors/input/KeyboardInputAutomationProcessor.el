;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;; 
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;; 
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;; 
;;;; Created By: Travis Berthelot
;;;;  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.input.automation.actions.script.condition.processors.input

(defclass KeyboardInputAutomationProcessor (JObject)
  ())

    
(defun KeyboardInputAutomationProcessor.jnew_0 ()
  (let ((this (make-instance 'KeyboardInputAutomationProcessor)))
    (KeyboardInputAutomationProcessor.jinit_0 this)
    this))

(defun KeyboardInputAutomationProcessor.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun KeyboardInputAutomationProcessor.jm_process_1 (l_keyActionScriptInputInterface)
  (let (l_logUtil l_commonStrings l_inputRobotInterface l_integer l_timeHelper l_toLong l_index)
    (cl-block jreturn
        (setf l_logUtil (LogUtil.jm_getInstance_0))
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (jm_putF_3 l_logUtil (JR.concat (slot-value (CommonLabels.jm_getInstance_0) 'f_START) (jm_toString_0 l_keyActionScriptInputInterface)) "KeyInputAutomationProcessor" (slot-value l_commonStrings 'f_PROCESS))
        (setf l_inputRobotInterface (jm_getInputRobotInterface_0 l_keyActionScriptInputInterface))
        (setf l_integer (jm_getKeyArray_0 l_keyActionScriptInputInterface))
        (if (= (jm_getDelayBetweenKeys_0 l_keyActionScriptInputInterface) 0)
            (progn
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index (length (jm_getKeyArray_0 l_keyActionScriptInputInterface)))
                    (cl-block jcontinue
                (if (jm_isPress_0 l_keyActionScriptInputInterface)
                    (progn
                    (jm_keyPress_1 l_inputRobotInterface (aref l_integer l_index)))))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (Thread.jm_sleep_1 (jm_getTime_0 l_keyActionScriptInputInterface))
            (progn
                (setf l_index (JR.i32 (- (length (jm_getKeyArray_0 l_keyActionScriptInputInterface)) 1)))
                (cl-block jbreak (while (>= l_index 0)
                    (cl-block jcontinue
                (if (jm_isRelease_0 l_keyActionScriptInputInterface)
                    (progn
                    (jm_keyRelease_1 l_inputRobotInterface (aref l_integer l_index)))))
                    (setf l_index (JR.i32 (- l_index 1)))))))
            (progn
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index (length (jm_getKeyArray_0 l_keyActionScriptInputInterface)))
                    (cl-block jcontinue
                (if (jm_isPress_0 l_keyActionScriptInputInterface)
                    (progn
                    (jm_keyPress_1 l_inputRobotInterface (aref l_integer l_index))))
                (Thread.jm_sleep_1 (jm_getTime_0 l_keyActionScriptInputInterface))
                (if (jm_isRelease_0 l_keyActionScriptInputInterface)
                    (progn
                    (jm_keyRelease_1 l_inputRobotInterface (aref l_integer l_index))))
                (setf l_timeHelper (TimeDelayHelper.jnew_1 (jm_getDelayBetweenKeys_0 l_keyActionScriptInputInterface)))
                (setf l_toLong 0)
                (cl-block jbreak (while (or (not (jm_isTimeTNT_0 l_timeHelper)) (> l_toLong 6000))
                        (cl-block jcontinue
                    (setf l_toLong (JR.i32 (+ l_toLong 1)))
                    (Thread.jm_sleep_1 50)))))
                    (setf l_index (JR.i32 (+ l_index 1)))))))))))


(JR.classPackage "KeyboardInputAutomationProcessor" "org.allbinary.input.automation.actions.script.condition.processors.input")

