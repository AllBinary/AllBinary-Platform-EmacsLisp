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
;;;; package org.allbinary.input.automation.module

(defclass TestInputAutomationWorker (JObject)
  ((f_captureWorker :initform nil)
   (f_imageComparisonWorker :initform nil)
   (f_motionRectanglesWorker :initform nil)
   (f_changedPixelsImageComparisonResultsWorker :initform nil)
   (f_saveMotionRectanglesAsImagesWorker :initform nil)
   (f_moveMouseToFirstMotionRectanglesResultsWorker :initform nil)))

    
(defun TestInputAutomationWorker.jnew_0 ()
  (let ((this (make-instance 'TestInputAutomationWorker)))
    (TestInputAutomationWorker.jinit_0 this)
    this))

(defun TestInputAutomationWorker.jinit_0 (this)
    
    
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_captureWorker) (ScreenCaptureImagesWorker.jnew_0))
        (setf (JR.lexicalField this 'f_changedPixelsImageComparisonResultsWorker) (SaveImageComparisonWorker.jnew_0))
        (setf (JR.lexicalField this 'f_saveMotionRectanglesAsImagesWorker) (SaveMotionRectanglesResultsWorker.jnew_0))
        (setf (JR.lexicalField this 'f_moveMouseToFirstMotionRectanglesResultsWorker) (TestInputForMotionRectanglesResultsWorker.jnew_0))
        (jm_addListenerInterface_1 (JR.lexicalField this 'f_motionRectanglesWorker) (JR.lexicalField this 'f_saveMotionRectanglesAsImagesWorker))
        (jm_addListenerInterface_1 (JR.lexicalField this 'f_motionRectanglesWorker) (JR.lexicalField this 'f_moveMouseToFirstMotionRectanglesResultsWorker))
        (jm_addListenerInterface_1 (JR.lexicalField this 'f_imageComparisonWorker) (JR.lexicalField this 'f_changedPixelsImageComparisonResultsWorker))
        (jm_addListenerInterface_1 (JR.lexicalField this 'f_imageComparisonWorker) (JR.lexicalField this 'f_motionRectanglesWorker))
        (jm_addListenerInterface_1 (JR.lexicalField this 'f_captureWorker) (JR.lexicalField this 'f_imageComparisonWorker))))
  this)


(JR.classPackage "TestInputAutomationWorker" "org.allbinary.input.automation.module")

