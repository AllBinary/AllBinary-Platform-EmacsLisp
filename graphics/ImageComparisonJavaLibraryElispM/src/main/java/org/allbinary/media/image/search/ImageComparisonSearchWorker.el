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
;;;; package org.allbinary.media.image.search

(defclass ImageComparisonSearchWorker (BasicEventHandler)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_imageComparisonInfoVector :initform nil)
   (f_index :initform 0)
   (f_running :initform nil)
   (f_imageSearchConstraintsInterface :initform nil)))

(JR.registerInterfaces (quote ImageComparisonSearchWorker) (quote (ImageComparisonResultsListener )))

    
(defun ImageComparisonSearchWorker.jnew_1 (l_imageSearchConstraintsInterface)
  (let ((this (make-instance 'ImageComparisonSearchWorker)))
    (ImageComparisonSearchWorker.jinit_1 this l_imageSearchConstraintsInterface)
    this))

(defun ImageComparisonSearchWorker.jinit_1 (this l_imageSearchConstraintsInterface)
  (JR.superInit "BasicEventHandler" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_imageComparisonInfoVector) (BasicArrayListD.jnew_0))
        (setf (JR.lexicalField this 'f_imageSearchConstraintsInterface) l_imageSearchConstraintsInterface)))
  this)

    
(unless (fboundp 'jm_onImageComparisonResultsEvent_1) (cl-defgeneric jm_onImageComparisonResultsEvent_1 (this p1)))
(cl-defmethod jm_onImageComparisonResultsEvent_1 ((this ImageComparisonSearchWorker) l_imageComparisonResultsEvent)
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_imageComparisonInfoVector) (jm_getImageComparisonResult_0 l_imageComparisonResultsEvent))
        (jm_run_0 this))))

    
(unless (fboundp 'jm_onEvent_1) (cl-defgeneric jm_onEvent_1 (this p1)))
(cl-defmethod jm_onEvent_1 ((this ImageComparisonSearchWorker) l_allBinaryEventObject)
  (let ()
    (cl-block jreturn
        (jm_onImageComparisonResultsEvent_1 this l_allBinaryEventObject))))

    
(unless (fboundp 'jm_isRunning_0) (cl-defgeneric jm_isRunning_0 (this)))
(cl-defmethod jm_isRunning_0 ((this ImageComparisonSearchWorker))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_running)))))

    
(unless (fboundp 'jm_setRunning_1) (cl-defgeneric jm_setRunning_1 (this p1)))
(cl-defmethod jm_setRunning_1 ((this ImageComparisonSearchWorker) l_running)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_running) l_running))))

    
(unless (fboundp 'jm_run_0) (cl-defgeneric jm_run_0 (this)))
(cl-defmethod jm_run_0 ((this ImageComparisonSearchWorker))
  (let (l_timeHelper l_imageComparisonInfo l_latestBufferedImage)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))
            (jm_setRunning_1 this t)
            (setf l_timeHelper (TimeDelayHelper.jnew_1 1000))
            (jm_setStartTimeTNT_0 l_timeHelper)
            (setf l_imageComparisonInfo (jm_get_1 (JR.lexicalField this 'f_imageComparisonInfoVector) 0))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_imageComparisonInfo) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))
            (setf l_latestBufferedImage (aref (jm_getBufferedImages_0 l_imageComparisonInfo) 1))
            (jm_remove_1 (JR.lexicalField this 'f_imageComparisonInfoVector) l_imageComparisonInfo)
            (setf (JR.lexicalField this 'f_index) (JR.i64 (+ (JR.lexicalField this 'f_index) 1)))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (CommonLabels.jm_getInstance_0) 'f_ELAPSED) (JR.str (jm_getElapsedTNT_0 l_timeHelper))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))
            (jm_setRunning_1 this nil)
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "ImageComparisonSearchWorker" "BasicEventHandler")
(JR.inheritStatics "ImageComparisonSearchWorker" "ImageComparisonResultsListener")


(JR.classPackage "ImageComparisonSearchWorker" "org.allbinary.media.image.search")

