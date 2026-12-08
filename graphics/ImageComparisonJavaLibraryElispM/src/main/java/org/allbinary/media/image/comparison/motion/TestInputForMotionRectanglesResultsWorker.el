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
;;;; package org.allbinary.media.image.comparison.motion

(defclass TestInputForMotionRectanglesResultsWorker (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_index :initform 0)
   (f_running :initform nil)
   (f_motionRectanglesVector :initform nil)))

(JR.registerInterfaces (quote TestInputForMotionRectanglesResultsWorker) (quote (MotionRectanglesResultsListener )))

    
(defun TestInputForMotionRectanglesResultsWorker.jnew_0 ()
  (let ((this (make-instance 'TestInputForMotionRectanglesResultsWorker)))
    (TestInputForMotionRectanglesResultsWorker.jinit_0 this)
    this))

(defun TestInputForMotionRectanglesResultsWorker.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_motionRectanglesVector) (BasicArrayListD.jnew_0))))
  this)

    
(unless (fboundp 'jm_getMotionRectanglesVector_0) (cl-defgeneric jm_getMotionRectanglesVector_0 (this)))
(cl-defmethod jm_getMotionRectanglesVector_0 ((this TestInputForMotionRectanglesResultsWorker))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_motionRectanglesVector)))))

    
(unless (fboundp 'jm_onMotionRectanglesImageComparisonResultsEvent_1) (cl-defgeneric jm_onMotionRectanglesImageComparisonResultsEvent_1 (this p1)))
(cl-defmethod jm_onMotionRectanglesImageComparisonResultsEvent_1 ((this TestInputForMotionRectanglesResultsWorker) l_motionRectanglesImageComparisonResultsEvent)
  (let ()
    (cl-block jreturn
        (jm_add_1 (jm_getMotionRectanglesVector_0 this) (jm_getMotionRectangles_0 l_motionRectanglesImageComparisonResultsEvent))
        (jm_run_0 this))))

    
(unless (fboundp 'jm_onEvent_1) (cl-defgeneric jm_onEvent_1 (this p1)))
(cl-defmethod jm_onEvent_1 ((this TestInputForMotionRectanglesResultsWorker) l_allBinaryEventObject)
  (let ()
    (cl-block jreturn
        (jm_onMotionRectanglesImageComparisonResultsEvent_1 this l_allBinaryEventObject))))

    
(unless (fboundp 'jm_isRunning_0) (cl-defgeneric jm_isRunning_0 (this)))
(cl-defmethod jm_isRunning_0 ((this TestInputForMotionRectanglesResultsWorker))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_running)))))

    
(unless (fboundp 'jm_setRunning_1) (cl-defgeneric jm_setRunning_1 (this p1)))
(cl-defmethod jm_setRunning_1 ((this TestInputForMotionRectanglesResultsWorker) l_running)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_running) l_running))))

    
(unless (fboundp 'jm_run_0) (cl-defgeneric jm_run_0 (this)))
(cl-defmethod jm_run_0 ((this TestInputForMotionRectanglesResultsWorker))
  (let (l_timeHelper l_motionRectangles l_motionRectangleVector l_rectangle l_robotHashtable l_inputTypeNameArray l_size l_inputTypeNameString l_inputRobotInterface l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))
            (jm_setRunning_1 this t)
            (setf l_timeHelper (TimeDelayHelper.jnew_1 1000))
            (jm_setStartTimeTNT_0 l_timeHelper)
            (setf l_motionRectangles (jm_get_1 (jm_getMotionRectanglesVector_0 this) 0))
            (setf l_motionRectangleVector (jm_getVector_0 l_motionRectangles))
            (if (> (jm_size_0 l_motionRectangleVector) 0)
                (progn
                (setf l_rectangle (jm_get_1 l_motionRectangleVector 0))
                (setf l_robotHashtable (jm_get_0 (InputRobotFactory.jm_getInstance_0)))
                (setf l_inputTypeNameArray (jm_toArray_0 (jm_keySet_0 l_robotHashtable)))
                (setf l_size (length l_inputTypeNameArray))
                (progn
                    (setf l_index 0)
                    (cl-block jbreak (while (< l_index l_size)
                        (cl-block jcontinue
                    (setf l_inputTypeNameString (aref l_inputTypeNameArray l_index))
                    (setf l_inputRobotInterface (jm_get_1 l_robotHashtable l_inputTypeNameString))
                    (jm_mouseMoveToTarget_1 l_inputRobotInterface l_rectangle)
                    (if (= (jm_compareTo_1 (jm_getName_0 l_inputRobotInterface) (TempInputRobotNames.jstatic_DX_NAME)) 0)
                        (progn
                        (jm_mousePress_1 l_inputRobotInterface (InputEvent.jstatic_BUTTON1_MASK))
                        (Thread.jm_sleep_1 300)
                        (jm_mouseRelease_1 l_inputRobotInterface (InputEvent.jstatic_BUTTON1_MASK))
                        (jm_mousePress_1 l_inputRobotInterface (InputEvent.jstatic_BUTTON2_MASK))
                        (Thread.jm_sleep_1 300)
                        (jm_mouseRelease_1 l_inputRobotInterface (InputEvent.jstatic_BUTTON2_MASK))
                        (jm_mousePress_1 l_inputRobotInterface (InputEvent.jstatic_BUTTON3_MASK))
                        (Thread.jm_sleep_1 300)
                        (jm_mouseRelease_1 l_inputRobotInterface (InputEvent.jstatic_BUTTON3_MASK))
                        (jm_keyPress_1 l_inputRobotInterface (KeyEvent.jstatic_VK_1))
                        (Thread.jm_sleep_1 300)
                        (jm_keyRelease_1 l_inputRobotInterface (KeyEvent.jstatic_VK_1))
                        (jm_keyPress_1 l_inputRobotInterface (KeyEvent.jstatic_VK_2))
                        (Thread.jm_sleep_1 300)
                        (jm_keyRelease_1 l_inputRobotInterface (KeyEvent.jstatic_VK_2))
                        (jm_keyPress_1 l_inputRobotInterface (KeyEvent.jstatic_VK_3))
                        (Thread.jm_sleep_1 300)
                        (jm_keyRelease_1 l_inputRobotInterface (KeyEvent.jstatic_VK_3))
                        (jm_keyPress_1 l_inputRobotInterface (KeyEvent.jstatic_VK_4))
                        (Thread.jm_sleep_1 300)
                        (jm_keyRelease_1 l_inputRobotInterface (KeyEvent.jstatic_VK_4))
                        (jm_keyPress_1 l_inputRobotInterface (KeyEvent.jstatic_VK_F1))
                        (Thread.jm_sleep_1 300)
                        (jm_keyRelease_1 l_inputRobotInterface (KeyEvent.jstatic_VK_F1)))))
                        (setf l_index (JR.i32 (+ l_index 1))))))))
            (setf (JR.lexicalField this 'f_index) (JR.i64 (+ (JR.lexicalField this 'f_index) 1)))
            (jm_remove_1 (jm_getMotionRectanglesVector_0 this) l_motionRectangles)
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (CommonLabels.jm_getInstance_0) 'f_ELAPSED) (JR.str (jm_getElapsedTNT_0 l_timeHelper))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "TestInputForMotionRectanglesResultsWorker" "MotionRectanglesResultsListener")


(JR.classPackage "TestInputForMotionRectanglesResultsWorker" "org.allbinary.media.image.comparison.motion")

