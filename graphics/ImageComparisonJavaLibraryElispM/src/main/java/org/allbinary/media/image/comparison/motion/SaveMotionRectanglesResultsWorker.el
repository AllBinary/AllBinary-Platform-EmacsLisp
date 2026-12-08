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

(defclass SaveMotionRectanglesResultsWorker (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_running :initform nil)
   (f_motionRectanglesVector :initform nil)))

(JR.registerInterfaces (quote SaveMotionRectanglesResultsWorker) (quote (MotionRectanglesResultsListener )))

    
(defun SaveMotionRectanglesResultsWorker.jnew_0 ()
  (let ((this (make-instance 'SaveMotionRectanglesResultsWorker)))
    (SaveMotionRectanglesResultsWorker.jinit_0 this)
    this))

(defun SaveMotionRectanglesResultsWorker.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_motionRectanglesVector) (BasicArrayListD.jnew_0))))
  this)

    
(unless (fboundp 'jm_getMotionRectanglesVector_0) (cl-defgeneric jm_getMotionRectanglesVector_0 (this)))
(cl-defmethod jm_getMotionRectanglesVector_0 ((this SaveMotionRectanglesResultsWorker))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_motionRectanglesVector)))))

    
(unless (fboundp 'jm_onMotionRectanglesImageComparisonResultsEvent_1) (cl-defgeneric jm_onMotionRectanglesImageComparisonResultsEvent_1 (this p1)))
(cl-defmethod jm_onMotionRectanglesImageComparisonResultsEvent_1 ((this SaveMotionRectanglesResultsWorker) l_motionRectanglesResultsEvent)
  (let ()
    (cl-block jreturn
        (jm_add_1 (jm_getMotionRectanglesVector_0 this) l_motionRectanglesResultsEvent)
        (jm_run_0 this))))

    
(unless (fboundp 'jm_onEvent_1) (cl-defgeneric jm_onEvent_1 (this p1)))
(cl-defmethod jm_onEvent_1 ((this SaveMotionRectanglesResultsWorker) l_allBinaryEventObject)
  (let ()
    (cl-block jreturn
        (jm_onMotionRectanglesImageComparisonResultsEvent_1 this l_allBinaryEventObject))))

    
(unless (fboundp 'jm_isRunning_0) (cl-defgeneric jm_isRunning_0 (this)))
(cl-defmethod jm_isRunning_0 ((this SaveMotionRectanglesResultsWorker))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_running)))))

    
(unless (fboundp 'jm_setRunning_1) (cl-defgeneric jm_setRunning_1 (this p1)))
(cl-defmethod jm_setRunning_1 ((this SaveMotionRectanglesResultsWorker) l_running)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_running) l_running))))

    
(unless (fboundp 'jm_run_0) (cl-defgeneric jm_run_0 (this)))
(cl-defmethod jm_run_0 ((this SaveMotionRectanglesResultsWorker))
  (let (l_timeHelper l_motionRectanglesResultsEvent l_motionRectangles)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))
            (jm_setRunning_1 this t)
            (setf l_timeHelper (TimeDelayHelper.jnew_1 1000))
            (jm_setStartTimeTNT_0 l_timeHelper)
            (setf l_motionRectanglesResultsEvent (jm_get_1 (jm_getMotionRectanglesVector_0 this) 0))
            (setf l_motionRectangles (jm_getMotionRectangles_0 l_motionRectanglesResultsEvent))
            (jm_save_2 (MotionRectanglesImageInputOutput.jnew_0) l_motionRectangles (jm_getFrame_0 l_motionRectanglesResultsEvent))
            (jm_remove_1 (jm_getMotionRectanglesVector_0 this) l_motionRectangles)
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (CommonLabels.jm_getInstance_0) 'f_ELAPSED) (JR.str (jm_getElapsedTNT_0 l_timeHelper))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "SaveMotionRectanglesResultsWorker" "MotionRectanglesResultsListener")


(JR.classPackage "SaveMotionRectanglesResultsWorker" "org.allbinary.media.image.comparison.motion")

