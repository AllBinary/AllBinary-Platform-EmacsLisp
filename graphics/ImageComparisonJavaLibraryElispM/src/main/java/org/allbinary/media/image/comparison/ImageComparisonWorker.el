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
;;;; package org.allbinary.media.image.comparison

(defclass ImageComparisonWorker (BasicEventHandler)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_bufferedImageVector :initform nil)
   (f_imageComparatorConstraintsInterface :initform nil)
   (f_imageComparator :initform nil)
   (f_running :initform nil)
   (f_index2 :initform 0)))

(JR.registerInterfaces (quote ImageComparisonWorker) (quote (CapturedImageWorkerResultsListener )))

    
(defun ImageComparisonWorker.jnew_1 (l_imageComparatorConstraintsInterface)
  (let ((this (make-instance 'ImageComparisonWorker)))
    (ImageComparisonWorker.jinit_1 this l_imageComparatorConstraintsInterface)
    this))

(defun ImageComparisonWorker.jinit_1 (this l_imageComparatorConstraintsInterface)
  (JR.superInit "BasicEventHandler" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_bufferedImageVector) (BasicArrayListD.jnew_0))
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_imageComparatorConstraintsInterface) l_imageComparatorConstraintsInterface)
        (setf (JR.lexicalField this 'f_imageComparator) (ImageComparator.jnew_1 l_imageComparatorConstraintsInterface))))
  this)

    
(unless (fboundp 'jm_isRunning_0) (cl-defgeneric jm_isRunning_0 (this)))
(cl-defmethod jm_isRunning_0 ((this ImageComparisonWorker))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_running)))))

    
(unless (fboundp 'jm_setRunning_1) (cl-defgeneric jm_setRunning_1 (this p1)))
(cl-defmethod jm_setRunning_1 ((this ImageComparisonWorker) l_running)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_running) l_running))))

    
(unless (fboundp 'jm_onCaptureEvent_1) (cl-defgeneric jm_onCaptureEvent_1 (this p1)))
(cl-defmethod jm_onCaptureEvent_1 ((this ImageComparisonWorker) l_capturedImageWorkerResultsEvent)
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_bufferedImageVector) l_capturedImageWorkerResultsEvent)
        (if (> (jm_size_0 (JR.lexicalField this 'f_bufferedImageVector)) 1)
            (progn
            (jm_run_0 this))))))

    
(unless (fboundp 'jm_onEvent_1) (cl-defgeneric jm_onEvent_1 (this p1)))
(cl-defmethod jm_onEvent_1 ((this ImageComparisonWorker) l_allBinaryEventObject)
  (let ()
    (cl-block jreturn
        (jm_onCaptureEvent_1 this l_allBinaryEventObject))))

    
(unless (fboundp 'jm_run_0) (cl-defgeneric jm_run_0 (this)))
(cl-defmethod jm_run_0 ((this ImageComparisonWorker))
  (let (l_timeHelper l_capturedImageWorkerResultsEvent l_imageComparisonResult l_frame l_imageComparisonResultFrameCacheable l_message)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))
            (jm_setRunning_1 this t)
            (setf l_timeHelper (TimeDelayHelper.jnew_1 1000))
            (jm_setStartTimeTNT_0 l_timeHelper)
            (if (jm_isFrameAllowed_1 (JR.lexicalField this 'f_imageComparatorConstraintsInterface) (JR.lexicalField this 'f_index2))
                (progn
                (setf l_capturedImageWorkerResultsEvent (JR.newArray nil 2))
                (setf (aref l_capturedImageWorkerResultsEvent 0) (jm_get_1 (JR.lexicalField this 'f_bufferedImageVector) 0))
                (setf (aref l_capturedImageWorkerResultsEvent 1) (jm_get_1 (JR.lexicalField this 'f_bufferedImageVector) 1))
                (if (and (jm_isImageValid_1 (JR.lexicalField this 'f_imageComparatorConstraintsInterface) (jm_getBufferedImage_0 (aref l_capturedImageWorkerResultsEvent 0))) (jm_isImageValid_1 (JR.lexicalField this 'f_imageComparatorConstraintsInterface) (jm_getBufferedImage_0 (aref l_capturedImageWorkerResultsEvent 1))))
                    (progn
                    (setf l_imageComparisonResult (jm_compare_5 (JR.lexicalField this 'f_imageComparator) (jm_getBufferedImage_0 (aref l_capturedImageWorkerResultsEvent 0)) (jm_getBufferedImage_0 (aref l_capturedImageWorkerResultsEvent 1)) (jm_getFrame_0 (aref l_capturedImageWorkerResultsEvent 0)) (jm_getFrame_0 (aref l_capturedImageWorkerResultsEvent 1)) 0))
                    (setf l_frame (jm_getFrame_0 (aref l_capturedImageWorkerResultsEvent 1)))
                    (setf l_imageComparisonResultFrameCacheable (ImageComparisonResultFrameCacheable.jnew_2 l_imageComparisonResult l_frame))
                    (jm_add_1 (ImageComparisonResultCacheSingleton.jm_getInstance_0) l_imageComparisonResultFrameCacheable)
                    (jm_fireEvent_1 this (ImageComparisonResultsEvent.jnew_2 this l_imageComparisonResult))
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendlong_1 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "Image Comparison Result: ") (jm_toString_0 l_imageComparisonResult)) " for frame: ") l_frame)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN)))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) "An Image Was Not Valid: Image Worker Event Processing terminated" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))))))
            (jm_remove_1 (JR.lexicalField this 'f_bufferedImageVector) 0)
            (setf (JR.lexicalField this 'f_index2) (JR.i32 (+ (JR.lexicalField this 'f_index2) 1)))
            (setf l_message (jm_toString_0 (jm_appendlong_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) "Frame: ") (JR.lexicalField this 'f_index2)) (slot-value (CommonLabels.jm_getInstance_0) 'f_ELAPSED)) (jm_getElapsedTNT_0 l_timeHelper))))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_message this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))
            (jm_setRunning_1 this nil)
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "ImageComparisonWorker" "BasicEventHandler")
(JR.inheritStatics "ImageComparisonWorker" "CapturedImageWorkerResultsListener")


(JR.classPackage "ImageComparisonWorker" "org.allbinary.media.image.comparison")

