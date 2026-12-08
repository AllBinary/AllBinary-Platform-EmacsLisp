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

(defclass MotionRectanglesResultsListener (JObject)
  ())

(JR.registerInterfaces (quote MotionRectanglesResultsListener) (quote (BasicEventListenerInterface )))

(defun MotionRectanglesResultsListener.jnew_0 ()
  (let ((this (make-instance 'MotionRectanglesResultsListener)))
    (MotionRectanglesResultsListener.jinit_0 this)
    this))

(defun MotionRectanglesResultsListener.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_onMotionRectanglesImageComparisonResultsEvent_1) (cl-defgeneric jm_onMotionRectanglesImageComparisonResultsEvent_1 (this p1)))
(cl-defmethod jm_onMotionRectanglesImageComparisonResultsEvent_1 ((this MotionRectanglesResultsListener) l_motionRectanglesImageComparisonResultsEvent)
  (JR.throw (JR.newException "AbstractMethodError" "onMotionRectanglesImageComparisonResultsEvent")))
(JR.inheritStatics "MotionRectanglesResultsListener" "BasicEventListenerInterface")


(JR.classPackage "MotionRectanglesResultsListener" "org.allbinary.media.image.comparison.motion")

