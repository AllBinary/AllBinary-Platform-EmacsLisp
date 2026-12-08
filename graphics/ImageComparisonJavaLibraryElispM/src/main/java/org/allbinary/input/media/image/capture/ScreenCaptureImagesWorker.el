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

(defclass ScreenCaptureImagesWorker (BasicEventHandler)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_running :initform nil)
   (f_screenScavangerRobot :initform nil)))

(JR.registerInterfaces (quote ScreenCaptureImagesWorker) (quote (CaptureWorkerInterface )))

(defvar ScreenCaptureImagesWorker.jcell_index :jnone)
(defun ScreenCaptureImagesWorker.jstatic_index ()
  (when (eq ScreenCaptureImagesWorker.jcell_index :jnone) (setq ScreenCaptureImagesWorker.jcell_index 0) (setq ScreenCaptureImagesWorker.jcell_index 0))
  ScreenCaptureImagesWorker.jcell_index)
(defun ScreenCaptureImagesWorker.jset_index (value) (setq ScreenCaptureImagesWorker.jcell_index value))
(gv-define-simple-setter ScreenCaptureImagesWorker.jstatic_index ScreenCaptureImagesWorker.jset_index)

    
(defun ScreenCaptureImagesWorker.jnew_0 ()
  (let ((this (make-instance 'ScreenCaptureImagesWorker)))
    (ScreenCaptureImagesWorker.jinit_0 this)
    this))

(defun ScreenCaptureImagesWorker.jinit_0 (this)
  (JR.superInit "BasicEventHandler" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_screenScavangerRobot) (ScreenScavangerRobot.jnew_0))
        (setf (ScreenCaptureImagesWorker.jstatic_index) (ProcessingFrameIndexFactory.jm_next_0))))
  this)

    
(unless (fboundp 'jm_isRunning_0) (cl-defgeneric jm_isRunning_0 (this)))
(cl-defmethod jm_isRunning_0 ((this ScreenCaptureImagesWorker))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_running)))))

    
(unless (fboundp 'jm_setRunning_1) (cl-defgeneric jm_setRunning_1 (this p1)))
(cl-defmethod jm_setRunning_1 ((this ScreenCaptureImagesWorker) l_running)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_running) l_running))))

    
(unless (fboundp 'jm_setThread_1) (cl-defgeneric jm_setThread_1 (this p1)))
(cl-defmethod jm_setThread_1 ((this ScreenCaptureImagesWorker) l_thread)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_run_0) (cl-defgeneric jm_run_0 (this)))
(cl-defmethod jm_run_0 ((this ScreenCaptureImagesWorker))
  (let (l_timeHelper l_bufferedImage l_frame l_capturedImageEvent)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))
            (jm_setRunning_1 this t)
            (setf l_timeHelper (TimeDelayHelper.jnew_1 1000))
            (cl-block jbreak (while (jm_isRunning_0 this)
                    (cl-block jcontinue
                (jm_setStartTimeTNT_0 l_timeHelper)
                (setf l_bufferedImage (aref (jm_getScreenAsBufferedImages_0 (JR.lexicalField this 'f_screenScavangerRobot)) 0))
                (setf l_frame (ScreenCaptureImagesWorker.jstatic_index))
                (setf (ScreenCaptureImagesWorker.jstatic_index) (JR.i64 (+ (ScreenCaptureImagesWorker.jstatic_index) 1)))
                (jm_add_1 (CapturedBufferedImagesCacheSingleton.jm_getInstance_0) (BufferedImageFrameCacheable.jnew_2 l_bufferedImage l_frame))
                (setf l_capturedImageEvent (CapturedImageWorkerResultsEvent.jnew_3 this l_frame l_bufferedImage))
                (jm_fireEvent_1 this l_capturedImageEvent)
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (CommonLabels.jm_getInstance_0) 'f_ELAPSED) (JR.str (jm_getElapsedTNT_0 l_timeHelper))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))
                (jm_setRunning_1 this nil))))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "ScreenCaptureImagesWorker" "BasicEventHandler")
(JR.inheritStatics "ScreenCaptureImagesWorker" "CaptureWorkerInterface")


(JR.classPackage "ScreenCaptureImagesWorker" "org.allbinary.input.media.image.capture")

