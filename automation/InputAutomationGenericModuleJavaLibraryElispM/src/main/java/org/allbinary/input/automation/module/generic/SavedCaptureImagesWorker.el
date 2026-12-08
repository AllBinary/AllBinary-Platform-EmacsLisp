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
;;;; package org.allbinary.input.automation.module.generic

(defclass SavedCaptureImagesWorker (BasicEventHandler)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_running :initform nil)
   (f_screenScavangerRobot :initform nil)
   (f_savedCaptureGenericProfileDataWorkerType :initform nil)))

(JR.registerInterfaces (quote SavedCaptureImagesWorker) (quote (CaptureWorkerInterface )))

(defvar SavedCaptureImagesWorker.jcell_index :jnone)
(defun SavedCaptureImagesWorker.jstatic_index ()
  (when (eq SavedCaptureImagesWorker.jcell_index :jnone) (setq SavedCaptureImagesWorker.jcell_index 0) (setq SavedCaptureImagesWorker.jcell_index 0))
  SavedCaptureImagesWorker.jcell_index)
(defun SavedCaptureImagesWorker.jset_index (value) (setq SavedCaptureImagesWorker.jcell_index value))
(gv-define-simple-setter SavedCaptureImagesWorker.jstatic_index SavedCaptureImagesWorker.jset_index)

    
(defun SavedCaptureImagesWorker.jnew_1 (l_savedCaptureGenericProfileDataWorkerType)
  (let ((this (make-instance 'SavedCaptureImagesWorker)))
    (SavedCaptureImagesWorker.jinit_1 this l_savedCaptureGenericProfileDataWorkerType)
    this))

(defun SavedCaptureImagesWorker.jinit_1 (this l_savedCaptureGenericProfileDataWorkerType)
  (JR.superInit "BasicEventHandler" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_savedCaptureGenericProfileDataWorkerType) l_savedCaptureGenericProfileDataWorkerType)
        (setf (JR.lexicalField this 'f_screenScavangerRobot) (ScreenScavangerRobot.jnew_0))
        (setf (SavedCaptureImagesWorker.jstatic_index) (ProcessingFrameIndexFactory.jm_next_0))))
  this)

    
(unless (fboundp 'jm_setThread_1) (cl-defgeneric jm_setThread_1 (this p1)))
(cl-defmethod jm_setThread_1 ((this SavedCaptureImagesWorker) l_thread)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_isRunning_0) (cl-defgeneric jm_isRunning_0 (this)))
(cl-defmethod jm_isRunning_0 ((this SavedCaptureImagesWorker))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_running)))))

    
(unless (fboundp 'jm_setRunning_1) (cl-defgeneric jm_setRunning_1 (this p1)))
(cl-defmethod jm_setRunning_1 ((this SavedCaptureImagesWorker) l_running)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_running) l_running))))

    
(unless (fboundp 'jm_run_0) (cl-defgeneric jm_run_0 (this)))
(cl-defmethod jm_run_0 ((this SavedCaptureImagesWorker))
  (let (l_timeHelper l_frame l_filePathStringBuffer l_filePath l_file l_bufferedImage l_capturedImageEvent)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))
            (jm_setRunning_1 this t)
            (setf l_timeHelper (TimeDelayHelper.jnew_1 1000))
            (cl-block jbreak (while (jm_isRunning_0 this)
                    (cl-block jcontinue
                (jm_setStartTimeTNT_0 l_timeHelper)
                (setf l_frame (SavedCaptureImagesWorker.jstatic_index))
                (setf l_filePathStringBuffer (StringMaker.jnew_0))
                (jm_append_1 l_filePathStringBuffer (jm_getPath_0 (JR.lexicalField this 'f_savedCaptureGenericProfileDataWorkerType)))
                (jm_append_1 l_filePathStringBuffer (LongUtil.jm_fillIn_1 (jm_toString_0 l_frame)))
                (jm_append_1 l_filePathStringBuffer (jm_getExtension_0 (slot-value (MediaDataFactory.jm_getInstance_0) 'f_JPG)))
                (setf l_filePath (jm_toString_0 l_filePathStringBuffer))
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Loading Image File Path: " l_filePath) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))
                (setf l_file (File.jnew_1 l_filePath))
                (if (jm_isFile_0 l_file)
                    (progn
                    (setf l_bufferedImage (ImageIO.jm_read_1 l_file))
                    (setf (SavedCaptureImagesWorker.jstatic_index) (JR.i64 (+ (SavedCaptureImagesWorker.jstatic_index) 1)))
                    (jm_add_1 (CapturedBufferedImagesCacheSingleton.jm_getInstance_0) (BufferedImageFrameCacheable.jnew_2 l_bufferedImage l_frame))
                    (setf l_capturedImageEvent (CapturedImageWorkerResultsEvent.jnew_3 this l_frame l_bufferedImage))
                    (jm_fireEvent_1 this l_capturedImageEvent))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Could Not Load File: " l_filePath) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))))
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (CommonLabels.jm_getInstance_0) 'f_ELAPSED) (JR.str (jm_getElapsedTNT_0 l_timeHelper))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))
                (jm_setRunning_1 this nil))))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "SavedCaptureImagesWorker" "BasicEventHandler")
(JR.inheritStatics "SavedCaptureImagesWorker" "CaptureWorkerInterface")


(JR.classPackage "SavedCaptureImagesWorker" "org.allbinary.input.automation.module.generic")

