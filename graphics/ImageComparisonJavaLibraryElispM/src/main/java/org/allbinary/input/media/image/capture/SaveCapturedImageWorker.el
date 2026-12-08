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
;;;; package org.allbinary.input.media.image.capture

(defclass SaveCapturedImageWorker (BasicEventHandler)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_running :initform nil)
   (f_capturedImageWorkerResultsEventVector :initform nil)))

(JR.registerInterfaces (quote SaveCapturedImageWorker) (quote (CapturedImageWorkerResultsListener )))

    
(defun SaveCapturedImageWorker.jnew_0 ()
  (let ((this (make-instance 'SaveCapturedImageWorker)))
    (SaveCapturedImageWorker.jinit_0 this)
    this))

(defun SaveCapturedImageWorker.jinit_0 (this)
  (JR.superInit "BasicEventHandler" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    (setf (slot-value this 'f_capturedImageWorkerResultsEventVector) (BasicArrayListD.jnew_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_isRunning_0) (cl-defgeneric jm_isRunning_0 (this)))
(cl-defmethod jm_isRunning_0 ((this SaveCapturedImageWorker))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_running)))))

    
(unless (fboundp 'jm_setRunning_1) (cl-defgeneric jm_setRunning_1 (this p1)))
(cl-defmethod jm_setRunning_1 ((this SaveCapturedImageWorker) l_running)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_running) l_running))))

    
(unless (fboundp 'jm_onCaptureEvent_1) (cl-defgeneric jm_onCaptureEvent_1 (this p1)))
(cl-defmethod jm_onCaptureEvent_1 ((this SaveCapturedImageWorker) l_capturedImageEvent)
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_capturedImageWorkerResultsEventVector) l_capturedImageEvent)
        (jm_run_0 this))))

    
(unless (fboundp 'jm_onEvent_1) (cl-defgeneric jm_onEvent_1 (this p1)))
(cl-defmethod jm_onEvent_1 ((this SaveCapturedImageWorker) l_allBinaryEventObject)
  (let ()
    (cl-block jreturn
        (jm_onCaptureEvent_1 this l_allBinaryEventObject))))

    
(unless (fboundp 'jm_run_0) (cl-defgeneric jm_run_0 (this)))
(cl-defmethod jm_run_0 ((this SaveCapturedImageWorker))
  (let (l_timeHelper l_capturedImageWorkerResultsEvent l_screenBufferedImage)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))
            (jm_setRunning_1 this t)
            (setf l_timeHelper (TimeDelayHelper.jnew_1 1000))
            (jm_setStartTimeTNT_0 l_timeHelper)
            (setf l_capturedImageWorkerResultsEvent (jm_get_1 (JR.lexicalField this 'f_capturedImageWorkerResultsEventVector) 0))
            (setf l_screenBufferedImage (jm_getBufferedImage_0 l_capturedImageWorkerResultsEvent))
            (jm_save_2 (CapturedImageInputOutput.jnew_0) l_screenBufferedImage (jm_getFrame_0 l_capturedImageWorkerResultsEvent))
            (jm_remove_1 (JR.lexicalField this 'f_capturedImageWorkerResultsEventVector) l_capturedImageWorkerResultsEvent)
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (CommonLabels.jm_getInstance_0) 'f_ELAPSED) (JR.str (jm_getElapsedTNT_0 l_timeHelper))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))
            (jm_setRunning_1 this nil)
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "SaveCapturedImageWorker" "BasicEventHandler")
(JR.inheritStatics "SaveCapturedImageWorker" "CapturedImageWorkerResultsListener")


(JR.classPackage "SaveCapturedImageWorker" "org.allbinary.input.media.image.capture")

