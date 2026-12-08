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

(defclass ImageComparisonResultsListener (JObject)
  ())

(JR.registerInterfaces (quote ImageComparisonResultsListener) (quote (BasicEventListenerInterface )))

(defun ImageComparisonResultsListener.jnew_0 ()
  (let ((this (make-instance 'ImageComparisonResultsListener)))
    (ImageComparisonResultsListener.jinit_0 this)
    this))

(defun ImageComparisonResultsListener.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_onImageComparisonResultsEvent_1) (cl-defgeneric jm_onImageComparisonResultsEvent_1 (this p1)))
(cl-defmethod jm_onImageComparisonResultsEvent_1 ((this ImageComparisonResultsListener) l_imageComparisonResultsEvent)
  (JR.throw (JR.newException "AbstractMethodError" "onImageComparisonResultsEvent")))
(JR.inheritStatics "ImageComparisonResultsListener" "BasicEventListenerInterface")


(JR.classPackage "ImageComparisonResultsListener" "org.allbinary.media.image.comparison")

