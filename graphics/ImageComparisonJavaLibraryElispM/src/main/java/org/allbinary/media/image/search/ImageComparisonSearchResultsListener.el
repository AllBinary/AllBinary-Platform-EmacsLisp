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

(defclass ImageComparisonSearchResultsListener (JObject)
  ())

(JR.registerInterfaces (quote ImageComparisonSearchResultsListener) (quote (BasicEventListenerInterface )))

(defun ImageComparisonSearchResultsListener.jnew_0 ()
  (let ((this (make-instance 'ImageComparisonSearchResultsListener)))
    (ImageComparisonSearchResultsListener.jinit_0 this)
    this))

(defun ImageComparisonSearchResultsListener.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_onImageComparisonResultsEvent_1) (cl-defgeneric jm_onImageComparisonResultsEvent_1 (this p1)))
(cl-defmethod jm_onImageComparisonResultsEvent_1 ((this ImageComparisonSearchResultsListener) l_imageComparisonSearchResultsEvent)
  (JR.throw (JR.newException "AbstractMethodError" "onImageComparisonResultsEvent")))
(JR.inheritStatics "ImageComparisonSearchResultsListener" "BasicEventListenerInterface")


(JR.classPackage "ImageComparisonSearchResultsListener" "org.allbinary.media.image.search")

